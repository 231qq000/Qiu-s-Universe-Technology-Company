import sqlite3
import mysql.connector
from flask import Flask, request, jsonify
import os
from dotenv import load_dotenv
from flask import send_from_directory
from flask_cors import CORS
# 加载.env文件中的环境变量
load_dotenv()

app = Flask(__name__)
CORS(app, resources={"/*": {"origins": "*"}})
# 配置Flask以正确处理中文JSON响应
app.config['JSON_AS_ASCII'] = False

# 数据库连接配置
db_config = {
    'mysql': {
        'host': 'localhost',
        'user': 'root',
        'password': '123456',
        'database': 'test'
    },
    'sqlite': {
        'database': os.environ.get('SQLITE_DB', 'database.db')
    }
}

# 获取数据库连接
def get_db_connection(db_type='sqlite'):
    if db_type == 'mysql':
        try:
            conn = mysql.connector.connect(
                host=db_config['mysql']['host'],
                user=db_config['mysql']['user'],
                password=db_config['mysql']['password'],
                database=db_config['mysql']['database'],
                port=3306,
                charset='utf8mb4'
            )
            return conn
        except mysql.connector.Error as e:
            print(f"MySQL连接错误: {str(e)}")
    else:
        try:
            conn = sqlite3.connect(db_config['sqlite']['database'])
            conn.row_factory = sqlite3.Row  # 使结果可以通过列名访问
            return conn
        except sqlite3.Error as e:
            print(f"SQLite连接错误: {str(e)}")

# 新增数据的函数
def insert_data(table_name, data, db_type='sqlite'):
    try:
        conn = get_db_connection(db_type)
        cursor = conn.cursor()
        
        # 检查表是否存在
        if db_type == 'mysql':
            cursor.execute("SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = %s", (table_name,))
        else:
            cursor.execute("SELECT COUNT(*) FROM sqlite_master WHERE type='table' AND name=?", (table_name,))
        
        if cursor.fetchone()[0] == 0:
            print(f"表 '{table_name}' 不存在")
        
        # 准备插入语句
        columns = ', '.join(data.keys())
        placeholders = ', '.join(['%s'] * len(data)) if db_type == 'mysql' else ', '.join(['?'] * len(data))
        insert_query = f"INSERT INTO {table_name} ({columns}) VALUES ({placeholders})"
        
        # 执行插入
        cursor.execute(insert_query, tuple(data.values()))
        conn.commit()
        
        # 获取插入的ID
        if db_type == 'mysql':
            last_id = cursor.lastrowid
        else:
            cursor.execute("SELECT last_insert_rowid()")
            last_id = cursor.fetchone()[0]
        
        cursor.close()
        conn.close()
        
        return last_id
        
    except Exception as e:
        if conn:
            conn.rollback()
        print(f"插入数据错误: {str(e)}")


# 9.25ccc新增：查询indexnews表的接口
@app.route('/api/query/indexnews', methods=['GET'])
def get_index_news():
    try:
        # 复用已有的数据库连接配置和方法
        conn = get_db_connection(db_type='mysql')
        cursor = conn.cursor(dictionary=True)
        # 查询indexnews表所有数据
        cursor.execute('SELECT * FROM indexnews')
        news_data = cursor.fetchall()
        cursor.close()
        conn.close()
        return jsonify({'success': True, 'data': news_data})
    except Exception as e:
        return jsonify({'success': False, 'error': str(e)}), 500

# 9.25ccc新增：查询indexdisplay表的接口
@app.route('/api/query/indexdisplay', methods=['GET'])
def get_index_display():
    try:
        conn = get_db_connection(db_type='mysql')
        cursor = conn.cursor(dictionary=True)
        cursor.execute('SELECT * FROM indexdisplay')
        display_data = cursor.fetchall()
        cursor.close()
        conn.close()
        return jsonify({'success': True, 'data': display_data})
    except Exception as e:
        return jsonify({'success': False, 'error': str(e)}), 500

# 9.25ccc新增：查询headerlogo表
@app.route('/api/query/header', methods=['GET'])
def get_header_info():
    try:
        conn = get_db_connection(db_type='mysql')
        cursor = conn.cursor(dictionary=True)
        cursor.execute('SELECT * FROM headerlogo LIMIT 1')  # 将表名改为headerlogo
        header_data = cursor.fetchone()
        cursor.close()
        conn.close()
        return jsonify({'success': True, 'data': header_data})
    except Exception as e:
        return jsonify({'success': False, 'error': str(e)}), 500


# 9.25ccc新增：查询productdetail表
@app.route('/api/query/product/<int:product_id>', methods=['GET'])
def api_query_product(product_id):
    try:
        # 复用 get_db_connection 函数连接 MySQL
        conn = get_db_connection(db_type='mysql')
        cursor = conn.cursor(dictionary=True)  # 结果以字典格式返回

        # 查询 productdetail 表中指定 ID 的产品
        query = "SELECT * FROM productdetail WHERE id = %s"
        cursor.execute(query, (product_id,))
        product = cursor.fetchone()

        cursor.close()
        conn.close()

        if product:
            return jsonify({'success': True, 'data': product})
        else:
            return jsonify({'success': False, 'error': f'产品 ID {product_id} 不存在'}), 404

    except Exception as e:
        return jsonify({'success': False, 'error': str(e)}), 500


#9.25ccc新增查询新闻详情（从newdetail 表）
@app.route('/api/query/news/<int:news_id>', methods=['GET'])
def api_query_news(news_id):
    try:
        # 连接 MySQL 数据库
        conn = get_db_connection(db_type='mysql')
        cursor = conn.cursor(dictionary=True)  # 结果以字典格式返回
        
        # 查询指定 ID 的新闻
        query = "SELECT * FROM newdetail WHERE id = %s"
        cursor.execute(query, (news_id,))
        news = cursor.fetchone()
        
        cursor.close()
        conn.close()
        
        if news:
            return jsonify({'success': True, 'data': news})
        else:
            return jsonify({'success': False, 'error': f'新闻 ID {news_id} 不存在'}), 404
            
    except Exception as e:
        return jsonify({'success': False, 'error': str(e)}), 500

# 9.25ccc新增：查询 companyinfo 表（全量数据）
@app.route('/api/query/companyinfo', methods=['GET'])
def get_all_company_info():
    try:
        conn = get_db_connection(db_type='mysql')
        cursor = conn.cursor(dictionary=True)
        cursor.execute('SELECT * FROM companyinfo')
        company_data = cursor.fetchall()
        cursor.close()
        conn.close()
        return jsonify({'success': True, 'data': company_data})
    except Exception as e:
        return jsonify({'success': False, 'error': str(e)}), 500

#9.25ccc新增：查询 profuilezizhi 表（全量数据）
@app.route('/api/query/profuilezizhi', methods=['GET'])
def get_profuile_zizhi():
    try:
        # 连接 MySQL 数据库
        conn = get_db_connection(db_type='mysql')
        cursor = conn.cursor(dictionary=True)
        # 查询表中所有数据
        cursor.execute('SELECT * FROM profuilezizhi')
        zizhi_data = cursor.fetchall()
        cursor.close()
        conn.close()
        # 返回 JSON 格式数据
        return jsonify({'success': True, 'data': zizhi_data})
    except Exception as e:
        # 异常时返回错误信息
        return jsonify({'success': False, 'error': str(e)}), 500

# 9.29ccc新增：查询 products 表所有产品（按sort_order排序）
@app.route('/api/query/products', methods=['GET'])
def get_all_products():
    try:
        conn = get_db_connection(db_type='mysql')
        cursor = conn.cursor(dictionary=True)
        # 按排序序号升序查询，确保前端展示顺序与图片一致
        cursor.execute('SELECT * FROM products ORDER BY sort_order ASC')
        products_data = cursor.fetchall()
        cursor.close()
        conn.close()
        
        if products_data:
            return jsonify({'success': True, 'data': products_data})
        else:
            return jsonify({'success': False, 'error': '产品数据不存在'}), 404
    except Exception as e:
        return jsonify({'success': False, 'error': str(e)}), 500

# 9.30ccc新增：查询 innerhtml 表
@app.route('/api/query/innerhtml', methods=['GET'])
def get_innerhtml_links():
    try:
        conn = get_db_connection(db_type='mysql')
        cursor = conn.cursor(dictionary=True)
        # 查询所有友情链接，按ID排序
        cursor.execute('SELECT * FROM innerhtml ORDER BY id ASC')
        links_data = cursor.fetchall()
        cursor.close()
        conn.close()
        return jsonify({'success': True, 'data': links_data})
    except Exception as e:
        return jsonify({'success': False, 'error': str(e)}), 500


# 更新数据的函数
def update_data(table_name, id_value, data, db_type='sqlite'):
    try:
        conn = get_db_connection(db_type)
        cursor = conn.cursor()
        
        # 检查表是否存在
        if db_type == 'mysql':
            cursor.execute("SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = %s", (table_name,))
        else:
            cursor.execute("SELECT COUNT(*) FROM sqlite_master WHERE type='table' AND name=?", (table_name,))
        
        if cursor.fetchone()[0] == 0:
            print(f"表 '{table_name}' 不存在")
        
        # 检查记录是否存在
        check_query = f"SELECT COUNT(*) FROM {table_name} WHERE id = %s" if db_type == 'mysql' else f"SELECT COUNT(*) FROM {table_name} WHERE id = ?"
        cursor.execute(check_query, (id_value,))
        
        if cursor.fetchone()[0] == 0:
            print(f"在表 '{table_name}' 中找不到ID为 '{id_value}' 的记录")
        
        # 准备更新语句
        set_clause = ', '.join([f"{key} = %s" for key in data.keys()]) if db_type == 'mysql' else ', '.join([f"{key} = ?" for key in data.keys()])
        update_query = f"UPDATE {table_name} SET {set_clause} WHERE id = %s" if db_type == 'mysql' else f"UPDATE {table_name} SET {set_clause} WHERE id = ?"
        
        # 执行更新
        params = list(data.values()) + [id_value]
        cursor.execute(update_query, tuple(params))
        conn.commit()
        
        cursor.close()
        conn.close()
        
        return True
        
    except Exception as e:
        if conn:
            conn.rollback()
        print(f"更新数据错误: {str(e)}")

# 删除数据的函数
def delete_data(table_name, id_value, db_type='sqlite'):
    try:
        conn = get_db_connection(db_type)
        cursor = conn.cursor()
        
        # 检查表是否存在
        if db_type == 'mysql':
            cursor.execute("SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = %s", (table_name,))
        else:
            cursor.execute("SELECT COUNT(*) FROM sqlite_master WHERE type='table' AND name=?", (table_name,))
        
        if cursor.fetchone()[0] == 0:
            print(f"表 '{table_name}' 不存在")
        
        # 检查记录是否存在
        check_query = f"SELECT COUNT(*) FROM {table_name} WHERE id = %s" if db_type == 'mysql' else f"SELECT COUNT(*) FROM {table_name} WHERE id = ?"
        cursor.execute(check_query, (id_value,))
        
        if cursor.fetchone()[0] == 0:
            print(f"在表 '{table_name}' 中找不到ID为 '{id_value}' 的记录")
        
        # 执行删除
        delete_query = f"DELETE FROM {table_name} WHERE id = %s" if db_type == 'mysql' else f"DELETE FROM {table_name} WHERE id = ?"
        cursor.execute(delete_query, (id_value,))
        conn.commit()
        
        cursor.close()
        conn.close()
        
        return True
        
    except Exception as e:
        if conn:
            conn.rollback()
        print(f"删除数据错误: {str(e)}")

# 查询数据的RESTful API
def query_data(table_name, id_value, db_type='sqlite'):
    try:
        conn = get_db_connection(db_type)
        cursor = conn.cursor()
        
        # 检查表是否存在
        if db_type == 'mysql':
            cursor.execute("SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = %s", (table_name,))
        else:
            cursor.execute("SELECT COUNT(*) FROM sqlite_master WHERE type='table' AND name=?", (table_name,))
        
        if cursor.fetchone()[0] == 0:
            print(f"表 '{table_name}' 不存在")
        
        # 查询数据
        query = f"SELECT * FROM {table_name} WHERE id = %s" if db_type == 'mysql' else f"SELECT * FROM {table_name} WHERE id = ?"
        cursor.execute(query, (id_value,))
        
        if db_type == 'mysql':
            columns = [desc[0] for desc in cursor.description]
            row = cursor.fetchone()
            result = dict(zip(columns, row)) if row else None
        else:
            row = cursor.fetchone()
            result = dict(row) if row else None
        
        cursor.close()
        conn.close()
        
        return result
        
    except Exception as e:
            print(f"查询错误: {str(e)}")

# 根据字段查询数据的函数
def query_by_field(table_name, conditions, limit=10, offset=0, db_type='sqlite'):
    try:
        conn = get_db_connection(db_type)
        cursor = conn.cursor()
        
        # 检查表是否存在
        if db_type == 'mysql':
            cursor.execute("SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = %s", (table_name,))
        else:
            cursor.execute("SELECT COUNT(*) FROM sqlite_master WHERE type='table' AND name=?", (table_name,))
        
        if cursor.fetchone()[0] == 0:
            print(f"表 '{table_name}' 不存在")
        
        # 检查字段是否存在
        if db_type == 'mysql':
            cursor.execute("SELECT column_name FROM information_schema.columns WHERE table_schema = DATABASE() AND table_name = %s", (table_name,))
        else:
            cursor.execute(f"PRAGMA table_info({table_name})")
        
        existing_columns = [row[0] for row in cursor.fetchall()] if db_type == 'mysql' else [row[1] for row in cursor.fetchall()]
        
        # 准备查询条件
        where_clauses = []
        params = []
        
        # 支持的操作符列表
        valid_operators = ['=', '>', '<', '>=', '<=', 'LIKE', 'IN', '!=', 'IS NULL', 'IS NOT NULL']
        
        for condition in conditions:
            column = condition.get('column')
            operator = condition.get('operator')
            value = condition.get('value')
            
            # 验证字段名
            if not column or column not in existing_columns:
                print(f"字段 '{column}' 不存在于表 '{table_name}' 中")
            
            # 验证操作符
            if not operator or operator not in valid_operators:
                print(f"不支持的操作符: {operator}，支持的操作符有: {', '.join(valid_operators)}")
            
            # 构建WHERE子句
            if operator == 'IN' and isinstance(value, list):
                placeholders = ', '.join(['%s'] * len(value)) if db_type == 'mysql' else ', '.join(['?'] * len(value))
                where_clauses.append(f"{column} IN ({placeholders})")
                params.extend(value)
            elif operator in ['IS NULL', 'IS NOT NULL']:
                where_clauses.append(f"{column} {operator}")
            else:
                where_clauses.append(f"{column} {operator} %s" if db_type == 'mysql' else f"{column} {operator} ?")
                params.append(value)
        
        # 构建完整查询语句
        query = f"SELECT * FROM {table_name}"
        if where_clauses:
            query += " WHERE " + " AND ".join(where_clauses)
        
        # 添加分页
        if db_type == 'mysql':
            query += " LIMIT %s OFFSET %s"
        else:
            query += " LIMIT ? OFFSET ?"
        params.extend([limit, offset])
        
        # 执行查询
        cursor.execute(query, tuple(params))
        
        # 处理结果
        results = []
        if db_type == 'mysql':
            columns = [desc[0] for desc in cursor.description]
            for row in cursor.fetchall():
                results.append(dict(zip(columns, row)))
        else:
            for row in cursor.fetchall():
                results.append(dict(row))
        
        # 获取总条数用于分页信息
        count_query = f"SELECT COUNT(*) FROM {table_name}"
        if where_clauses:
            count_query += " WHERE " + " AND ".join(where_clauses)
        
        cursor.execute(count_query, tuple(params[:-2]))  # 排除limit和offset参数
        total_count = cursor.fetchone()[0]
        
        cursor.close()
        conn.close()
        
        # 返回结果和分页信息
        return {
            'data': results,
            'total': total_count,
            'limit': limit,
            'offset': offset
        }
        
    except Exception as e:
        if conn:
            conn.close()
        print(f"字段查询错误: {str(e)}")

# RESTful API 端点示例
@app.route('/api/query/<string:db_type>/<string:table_name>/<string:id_value>', methods=['GET'])
def api_query(db_type, table_name, id_value):
    try:
        if db_type not in ['mysql', 'sqlite']:
            return jsonify({'error': '不支持的数据库类型，支持的类型: mysql, sqlite'}), 400
        
        result = query_data(table_name, id_value, db_type)
        
        if result:
            return jsonify(result)
        else:
            return jsonify({'error': f"在表 '{table_name}' 中找不到ID为 '{id_value}' 的记录"}), 404
            
    except Exception as e:
        print(f"查询异常: {str(e)}")
        return jsonify({'error': str(e)}), 500

# 批量查询端点
@app.route('/api/query/<string:db_type>/<string:table_name>', methods=['POST'])
def api_batch_query(db_type, table_name):
    try:
        if db_type not in ['mysql', 'sqlite']:
            return jsonify({'error': '不支持的数据库类型，支持的类型: mysql, sqlite'}), 400
        
        data = request.json
        if not data or 'ids' not in data or not isinstance(data['ids'], list):
            return jsonify({'error': '请求体必须包含ids数组'}), 400
        
        results = []
        for id_value in data['ids']:
            if not str(id_value).isalnum():
                results.append({'id': id_value, 'error': 'ID只能包含字母和数字'})
                continue
            
            try:
                result = query_data(table_name, str(id_value), db_type)
                if result:
                    results.append(result)
                else:
                    results.append({'id': id_value, 'error': f"找不到记录"})
            except Exception as e:
                results.append({'id': id_value, 'error': str(e)})
        
        return jsonify(results)
        
    except Exception as e:
        return jsonify({'error': str(e)}), 500

# 根据字段查询数据端点
@app.route('/api/query/field/<string:db_type>/<string:table_name>', methods=['POST'])
def api_query_by_field(db_type, table_name):
    try:
        if db_type not in ['mysql', 'sqlite']:
            return jsonify({'error': '不支持的数据库类型，支持的类型: mysql, sqlite'}), 400
        
        data = request.json
        if not data:
            return jsonify({'error': '请求体不能为空'}), 400
        
        conditions = data.get('conditions', [])
        if not isinstance(conditions, list):
            return jsonify({'error': 'conditions必须是一个数组'}), 400
        
        limit = data.get('limit', 10)
        offset = data.get('offset', 0)
        
        try:
            limit = int(limit)
            offset = int(offset)
        except ValueError:
            return jsonify({'error': 'limit和offset必须是整数'}), 400
        
        if limit < 1 or limit > 1000:
            return jsonify({'error': 'limit必须在1到1000之间'}), 400
        
        if offset < 0:
            return jsonify({'error': 'offset不能为负数'}), 400
        
        result = query_by_field(table_name, conditions, limit, offset, db_type)
        
        return jsonify(result)
        
    except Exception as e:
        return jsonify({'error': str(e)}), 500

# 新增数据端点
@app.route('/api/insert/<string:db_type>/<string:table_name>', methods=['POST'])
def api_insert(db_type, table_name):
    try:
        if db_type not in ['mysql', 'sqlite']:
            return jsonify({'error': '不支持的数据库类型，支持的类型: mysql, sqlite'}), 400
        
        data = request.json
        if not data:
            return jsonify({'error': '请求体不能为空'}), 400
        
        for key in data.keys():
            if not key.isalnum() and '_' not in key:
                return jsonify({'error': f'字段名 {key} 只能包含字母、数字和下划线'}), 400
        
        last_id = insert_data(table_name, data, db_type)
        
        return jsonify({'success': True, 'last_id': last_id})
        
    except Exception as e:
        return jsonify({'error': str(e)}), 500

# 更新数据端点
@app.route('/api/update/<string:db_type>/<string:table_name>/<string:id_value>', methods=['PUT'])
def api_update(db_type, table_name, id_value):
    try:
        if db_type not in ['mysql', 'sqlite']:
            return jsonify({'error': '不支持的数据库类型，支持的类型: mysql, sqlite'}), 400
        
        data = request.json
        if not data:
            return jsonify({'error': '请求体不能为空'}), 400
        
        for key in data.keys():
            if not key.isalnum() and '_' not in key:
                return jsonify({'error': f'字段名 {key} 只能包含字母、数字和下划线'}), 400
        
        update_data(table_name, id_value, data, db_type)
        
        return jsonify({'success': True})
        
    except Exception as e:
        return jsonify({'error': str(e)}), 500

# 删除数据端点
@app.route('/api/delete/<string:db_type>/<string:table_name>/<string:id_value>', methods=['DELETE'])
def api_delete(db_type, table_name, id_value):
    try:
        if db_type not in ['mysql', 'sqlite']:
            return jsonify({'error': '不支持的数据库类型，支持的类型: mysql, sqlite'}), 400
        
        delete_data(table_name, id_value, db_type)
        
        return jsonify({'success': True})
        
    except Exception as e:
        return jsonify({'error': str(e)}), 500
        
@app.route('/img/<path:filename>')
def serve_image(filename):
    try:
        return send_from_directory('img', filename)
    except Exception as e:
        return jsonify({'error': f'无法找到文件: {str(e)}'}), 404


# 测试数据库连接的方法
def test_db_connection(db_type='sqlite'):
    try:
        conn = get_db_connection(db_type)
        cursor = conn.cursor()
        if db_type == 'mysql':
            cursor.execute("SELECT 1")
        else:
            cursor.execute("SELECT 1")
        result = cursor.fetchone()[0]
        cursor.close()
        conn.close()
        return result == 1
    except Exception as e:
        print(f"数据库连接测试失败: {str(e)}")
        return False


if __name__ == '__main__':
    debug_mode = os.environ.get('DEBUG', 'True').lower() == 'true'
    app.run(host='0.0.0.0', port=5000, debug=debug_mode)
