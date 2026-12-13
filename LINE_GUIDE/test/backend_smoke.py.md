# test/backend_smoke.py

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/test/backend_smoke.py)

172 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | """Run against a disposable database. Creates uniquely named test accounts/data.
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
   2 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   3 | python test/backend_smoke.py --url http://127.0.0.1:8091 --second-url http://127.0.0.1:8092
     | // Provides python test/backend_smoke.py --url http://127.0.0.1:8091 --second-url http://127.0.0.1:8092 to the enclosing declaration. Its meaning depends on the surrounding block and file format.
   4 | Use two PHP worker processes sharing the same test database for concurrency proof.
     | // Continues the surrounding declaration or expression near python test/backend_smoke.py --url http://127.0.0.1:8091 --second-url http://127.0.0.. This value or token is interpreted with the adjacent lines.
   5 | """
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
   6 | import argparse
     | // Loads or exposes argparse for this file. Moving the dependency requires updating this reference.
   7 | import base64
     | // Loads or exposes base64 for this file. Moving the dependency requires updating this reference.
   8 | from concurrent.futures import ThreadPoolExecutor
     | // Continues the surrounding declaration or expression near import base64. This value or token is interpreted with the adjacent lines.
   9 | from datetime import date, timedelta
     | // Continues the surrounding declaration or expression near from concurrent.futures import ThreadPoolExecutor. This value or token is interpreted with the adjacent lines.
  10 | import json
     | // Loads or exposes json for this file. Moving the dependency requires updating this reference.
  11 | import struct
     | // Loads or exposes struct for this file. Moving the dependency requires updating this reference.
  12 | import threading
     | // Loads or exposes threading for this file. Moving the dependency requires updating this reference.
  13 | import urllib.error
     | // Loads or exposes urllib.error for this file. Moving the dependency requires updating this reference.
  14 | import urllib.parse
     | // Loads or exposes urllib.parse for this file. Moving the dependency requires updating this reference.
  15 | import urllib.request
     | // Loads or exposes urllib.request for this file. Moving the dependency requires updating this reference.
  16 | import uuid
     | // Loads or exposes uuid for this file. Moving the dependency requires updating this reference.
  17 | import zlib
     | // Loads or exposes zlib for this file. Moving the dependency requires updating this reference.
  18 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  19 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  20 | # Makes JSON requests using the same action, token and role contract as Flutter.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  21 | class Client:
     | // Declares Client and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  22 |     def __init__(self, url, role='penitip'):
     | // Calls or declares __init__ with the shown arguments. Different inputs can change its result, selection or side effects.
  23 |         self.url = url
     | // Updates self.url using url. Later reads see this changed value.
  24 |         self.role = role
     | // Updates self.role using role. Later reads see this changed value.
  25 |         self.token = ''
     | // Updates self.token using ''. Later reads see this changed value.
  26 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  27 |     # Checks both HTTP status and response body. Changing expected should match an intentional API change.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  28 |     def call(self, action, expected=200, **values):
     | // Calls or declares call with the shown arguments. Different inputs can change its result, selection or side effects.
  29 |         request = urllib.request.Request(
     | // Updates request using urllib.request.Request(. Later reads see this changed value.
  30 |             self.url + ('/uploadimage.php' if action == 'upload' else '/api.php'),
     | // Continues the surrounding declaration or expression near request = urllib.request.Request(. This value or token is interpreted with the adjacent lines.
  31 |             json.dumps({'action': action, **values}).encode(),
     | // Calls or declares json.dumps with the shown arguments. Different inputs can change its result, selection or side effects.
  32 |             {'Content-Type': 'application/json', 'X-Role': self.role,
     | // Continues the surrounding declaration or expression near json.dumps({'action': action, **values}).encode(),. This value or token is interpreted with the adjacent lines.
  33 |              'Authorization': 'Bearer ' + self.token},
     | // Authorization carries the bearer token used by PHP to authenticate an API request.
  34 |         )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  35 |         try:
     | // Continues the surrounding declaration or expression near ). This value or token is interpreted with the adjacent lines.
  36 |             response = urllib.request.urlopen(request, timeout=40)
     | // Updates response using urllib.request.urlopen(request, timeout=40). Later reads see this changed value.
  37 |         except urllib.error.HTTPError as error:
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
  38 |             response = error
     | // Updates response using error. Later reads see this changed value.
  39 |         body = json.load(response)
     | // Updates body using json.load(response). Later reads see this changed value.
  40 |         assert response.code == expected, (action, response.code, body)
     | // Expects response.code == expected, (action, response.code, body). Changing the expected value changes what regression the test detects.
  41 |         if expected != 200:
     | // Continues the surrounding declaration or expression near assert response.code == expected, (action, response.code, body). This value or token is interpreted with the adjacent lines.
  42 |             return body
     | // Exits this function or callback with body. Its caller uses this return value or depends on the early exit.
  43 |         assert body['result'] == 'success', body
     | // Expects body['result'] == 'success', body. Changing the expected value changes what regression the test detects.
  44 |         return body['data']
     | // Exits this function or callback with body['data']. Its caller uses this return value or depends on the early exit.
  45 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  46 |     def register(self, name, suffix):
     | // Calls or declares register with the shown arguments. Different inputs can change its result, selection or side effects.
  47 |         result = self.call('register', name=name, email=f'{suffix}@example.com', password='TestPassword123!')
     | // Updates result using self.call('register', name=name, email=f'{suffix}@example.com', password='TestPassword123!'). Later reads see this changed value.
  48 |         self.token = result['token']
     | // Updates self.token using result['token']. Later reads see this changed value.
  49 |         return result['user']
     | // Exits this function or callback with result['user']. Its caller uses this return value or depends on the early exit.
  50 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  51 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  52 | # Builds a tiny valid upload fixture without external dependencies.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  53 | def png():
     | // Calls or declares png with the shown arguments. Different inputs can change its result, selection or side effects.
  54 |     def chunk(kind, data):
     | // Calls or declares chunk with the shown arguments. Different inputs can change its result, selection or side effects.
  55 |         return struct.pack('>I', len(data)) + kind + data + struct.pack('>I', zlib.crc32(kind + data))
     | // Exits this function or callback with struct.pack('>I', len(data)) + kind + data + struct.pack('>I', zlib.crc32(kind + data)). Its caller uses this return value or depends on the early exit.
  56 |     image = b'\x89PNG\r\n\x1a\n'
     | // Updates image using b'\x89PNG\r\n\x1a\n'. Later reads see this changed value.
  57 |     image += chunk(b'IHDR', struct.pack('>IIBBBBB', 1, 1, 8, 2, 0, 0, 0))
     | // Updates image using chunk(b'IHDR', struct.pack('>IIBBBBB', 1, 1, 8, 2, 0, 0, 0)). Later reads see this changed value.
  58 |     image += chunk(b'IDAT', zlib.compress(b'\x00\x18\x77\x6c'))
     | // Updates image using chunk(b'IDAT', zlib.compress(b'\x00\x18\x77\x6c')). Later reads see this changed value.
  59 |     image += chunk(b'IEND', b'')
     | // Updates image using chunk(b'IEND', b''). Later reads see this changed value.
  60 |     return base64.b64encode(image).decode()
     | // Exits this function or callback with base64.b64encode(image).decode(). Its caller uses this return value or depends on the early exit.
  61 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  62 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  63 | # Exercises the shopping workflow and concurrency against a disposable database.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  64 | def run(url, second_url):
     | // Calls or declares run with the shown arguments. Different inputs can change its result, selection or side effects.
  65 |     suffix = uuid.uuid4().hex
     | // Updates suffix using uuid.uuid4().hex. Later reads see this changed value.
  66 |     seller = Client(url, 'jastiper')
     | // Updates seller using Client(url, 'jastiper'). Later reads see this changed value.
  67 |     buyer = Client(url)
     | // Updates buyer using Client(url). Later reads see this changed value.
  68 |     rival = Client(second_url)
     | // Updates rival using Client(second_url). Later reads see this changed value.
  69 |     owner = seller.register('Jastiper Test', 'seller-' + suffix)
     | // Updates owner using seller.register('Jastiper Test', 'seller-' + suffix). Later reads see this changed value.
  70 |     buyer.register('Penitip Test', 'buyer-' + suffix)
     | // Calls or declares buyer.register with the shown arguments. Different inputs can change its result, selection or side effects.
  71 |     rival.register('Penitip Rival', 'rival-' + suffix)
     | // Calls or declares rival.register with the shown arguments. Different inputs can change its result, selection or side effects.
  72 |     seller.call('login', expected=401, email='seller-' + suffix + '@example.com', password='incorrect')
     | // Calls or declares seller.call with the shown arguments. Different inputs can change its result, selection or side effects.
  73 |     Client(url).call('me', expected=401)
     | // Calls or declares Client with the shown arguments. Different inputs can change its result, selection or side effects.
  74 |     buyer.call('save_trip', expected=403)
     | // Calls or declares buyer.call with the shown arguments. Different inputs can change its result, selection or side effects.
  75 |     seller.call('save_trip', expected=422, name='Invalid', destination='Tokyo', departure='2026-02-30', return_date='2026-03-01')
     | // Calls or declares seller.call with the shown arguments. Different inputs can change its result, selection or side effects.
  76 |     trip = seller.call('save_trip', name='Tokyo test ' + suffix, destination='Tokyo',
     | // Updates trip using seller.call('save_trip', name='Tokyo test ' + suffix, destination='Tokyo'. Later reads see this changed value.
  77 |                        departure=date.today().isoformat(), return_date=(date.today() + timedelta(days=3)).isoformat())['id']
     | // Updates departure using date.today().isoformat(), return_date=(date.today() + timedelta(days=3)).isoformat())['id']. Later reads see this changed value.
  78 |     buyer.call('save_trip', expected=403, id=trip)
     | // Calls or declares buyer.call with the shown arguments. Different inputs can change its result, selection or side effects.
  79 |     seller.call('upload', expected=422, image=base64.b64encode(b'<?php echo 1;?>').decode())
     | // Calls or declares seller.call with the shown arguments. Different inputs can change its result, selection or side effects.
  80 |     photo = seller.call('upload', image=png())['path']
     | // Updates photo using seller.call('upload', image=png())['path']. Later reads see this changed value.
  81 |     assert photo.startswith('images/' + str(owner['id']) + '/') and photo.endswith('.png')
     | // Expects photo.startswith('images/' + str(owner['id']) + '/') and photo.endswith('.png'). Changing the expected value changes what regression the test detects.
  82 |     with urllib.request.urlopen(url + '/image.php?path=' + urllib.parse.quote(photo)) as response:
     | // Continues the surrounding declaration or expression near assert photo.startswith('images/' + str(owner['id']) + '/') and photo.endswith('.png'. This value or token is interpreted with the adjacent lines.
  83 |         assert response.headers['Access-Control-Allow-Origin'] == '*'
     | // Expects response.headers['Access-Control-Allow-Origin'] == '*'. Changing the expected value changes what regression the test detects.
  84 |         assert response.read(8) == b'\x89PNG\r\n\x1a\n'
     | // Expects response.read(8) == b'\x89PNG\r\n\x1a\n'. Changing the expected value changes what regression the test detects.
  85 |     product = seller.call('save_product', trip_id=trip, name='Tokyo Banana', description='Test product',
     | // Updates product using seller.call('save_product', trip_id=trip, name='Tokyo Banana', description='Test product'. Later reads see this changed value.
  86 |                           price=150000, stock=3, photo=photo, category_ids=[1, 2])['id']
     | // price represents the price in whole rupiah; checkout uses current server prices and saves an order snapshot.
  87 |     buyer.call('save_product', expected=403, trip_id=trip)
     | // Calls or declares buyer.call with the shown arguments. Different inputs can change its result, selection or side effects.
  88 |     results = buyer.call('catalog', name='Tokyo Banana', destination=suffix, category_id=2)
     | // Updates results using buyer.call('catalog', name='Tokyo Banana', destination=suffix, category_id=2). Later reads see this changed value.
  89 |     assert len(results) == 1 and len(results[0]['categories']) == 2
     | // Expects len(results) == 1 and len(results[0]['categories']) == 2. Changing the expected value changes what regression the test detects.
  90 |     buyer.call('favorite', product_id=product, enabled=True)
     | // Calls or declares buyer.call with the shown arguments. Different inputs can change its result, selection or side effects.
  91 |     assert any(p['id'] == product for p in buyer.call('catalog', favorites=True))
     | // Expects any(p['id'] == product for p in buyer.call('catalog', favorites=True)). Changing the expected value changes what regression the test detects.
  92 |     buyer.call('request', trip_id=trip, name='Matcha', description='One matcha snack')
     | // Calls or declares buyer.call with the shown arguments. Different inputs can change its result, selection or side effects.
  93 |     request = seller.call('trip', id=trip)['requests'][0]
     | // Updates request using seller.call('trip', id=trip)['requests'][0]. Later reads see this changed value.
  94 |     seller.call('review_request', id=request['id'], approve=True, price=50000, stock=2, photo=photo, category_ids=[1])
     | // Calls or declares seller.call with the shown arguments. Different inputs can change its result, selection or side effects.
  95 |     seller.call('review_request', expected=422, id=request['id'], approve=True, price=50000, stock=2, photo=photo, category_ids=[1])
     | // Calls or declares seller.call with the shown arguments. Different inputs can change its result, selection or side effects.
  96 |     assert buyer.call('trip', id=trip)['requests'][0]['status'] == 'approved'
     | // Expects buyer.call('trip', id=trip)['requests'][0]['status'] == 'approved'. Changing the expected value changes what regression the test detects.
  97 |     buyer.call('cart_set', product_id=product, quantity=2)
     | // Calls or declares buyer.call with the shown arguments. Different inputs can change its result, selection or side effects.
  98 |     buyer.call('checkout', expected=422, operation_key='insufficient-balance')
     | // Calls or declares buyer.call with the shown arguments. Different inputs can change its result, selection or side effects.
  99 |     assert int(buyer.call('product', id=product)['stock']) == 3
     | // Expects int(buyer.call('product', id=product)['stock']) == 3. Changing the expected value changes what regression the test detects.
 100 |     assert len(buyer.call('cart')) == 1
     | // Expects len(buyer.call('cart')) == 1. Changing the expected value changes what regression the test detects.
 101 |     assert int(buyer.call('wallet')['balance']) == 0
     | // Expects int(buyer.call('wallet')['balance']) == 0. Changing the expected value changes what regression the test detects.
 102 |     buyer.call('topup', amount=1000000, operation_key='topup-test')
     | // Calls or declares buyer.call with the shown arguments. Different inputs can change its result, selection or side effects.
 103 |     buyer.call('topup', amount=1000000, operation_key='topup-test')
     | // Calls or declares buyer.call with the shown arguments. Different inputs can change its result, selection or side effects.
 104 |     buyer.call('topup', expected=422, amount=2000000, operation_key='topup-test')
     | // Calls or declares buyer.call with the shown arguments. Different inputs can change its result, selection or side effects.
 105 |     assert int(buyer.call('wallet')['balance']) == 1000000
     | // Expects int(buyer.call('wallet')['balance']) == 1000000. Changing the expected value changes what regression the test detects.
 106 |     buyer.call('cart_set', product_id=product, quantity=2)
     | // Calls or declares buyer.call with the shown arguments. Different inputs can change its result, selection or side effects.
 107 |     result = buyer.call('checkout', operation_key='checkout-test')
     | // Updates result using buyer.call('checkout', operation_key='checkout-test'). Later reads see this changed value.
 108 |     assert buyer.call('checkout', operation_key='checkout-test') == result
     | // Expects buyer.call('checkout', operation_key='checkout-test') == result. Changing the expected value changes what regression the test detects.
 109 |     assert buyer.call('cart') == []
     | // Expects buyer.call('cart') == []. Changing the expected value changes what regression the test detects.
 110 |     assert int(buyer.call('wallet')['balance']) == 700000
     | // Expects int(buyer.call('wallet')['balance']) == 700000. Changing the expected value changes what regression the test detects.
 111 |     assert int(seller.call('wallet')['balance']) == 0
     | // Expects int(seller.call('wallet')['balance']) == 0. Changing the expected value changes what regression the test detects.
 112 |     assert int(buyer.call('product', id=product)['stock']) == 1
     | // Expects int(buyer.call('product', id=product)['stock']) == 1. Changing the expected value changes what regression the test detects.
 113 |     order = buyer.call('orders')[0]
     | // Updates order using buyer.call('orders')[0]. Later reads see this changed value.
 114 |     buyer.call('order_status', expected=422, id=order['id'], status='completed')
     | // Calls or declares buyer.call with the shown arguments. Different inputs can change its result, selection or side effects.
 115 |     rival.call('order_status', expected=403, id=order['id'], status='completed')
     | // Calls or declares rival.call with the shown arguments. Different inputs can change its result, selection or side effects.
 116 |     seller.call('order_status', id=order['id'], status='purchased')
     | // Calls or declares seller.call with the shown arguments. Different inputs can change its result, selection or side effects.
 117 |     seller.call('order_status', id=order['id'], status='delivered')
     | // Calls or declares seller.call with the shown arguments. Different inputs can change its result, selection or side effects.
 118 |     buyer.call('order_status', id=order['id'], status='completed')
     | // Calls or declares buyer.call with the shown arguments. Different inputs can change its result, selection or side effects.
 119 |     buyer.call('order_status', id=order['id'], status='completed')
     | // Calls or declares buyer.call with the shown arguments. Different inputs can change its result, selection or side effects.
 120 |     assert int(seller.call('wallet')['balance']) == 300000
     | // Expects int(seller.call('wallet')['balance']) == 300000. Changing the expected value changes what regression the test detects.
 121 |     buyer.call('review', order_id=order['id'], rating=5, comment='Great trip')
     | // Calls or declares buyer.call with the shown arguments. Different inputs can change its result, selection or side effects.
 122 |     buyer.call('review', expected=422, order_id=order['id'], rating=5, comment='Duplicate')
     | // Calls or declares buyer.call with the shown arguments. Different inputs can change its result, selection or side effects.
 123 |     assert len(buyer.call('product', id=product)['reviews']) == 1
     | // Expects len(buyer.call('product', id=product)['reviews']) == 1. Changing the expected value changes what regression the test detects.
 124 |     seller.call('trip_status', id=trip, status='live')
     | // Calls or declares seller.call with the shown arguments. Different inputs can change its result, selection or side effects.
 125 |     seller.call('checkin', trip_id=trip, latitude=-7.32, longitude=112.77, accuracy=12,
     | // Calls or declares seller.call with the shown arguments. Different inputs can change its result, selection or side effects.
 126 |                 note='Shop check-in', photo=photo)
     | // Updates note using 'Shop check-in', photo=photo). Later reads see this changed value.
 127 |     assert len(buyer.call('trip', id=trip)['checkins']) == 1
     | // Expects len(buyer.call('trip', id=trip)['checkins']) == 1. Changing the expected value changes what regression the test detects.
 128 |     seller.call('checkin', expected=422, trip_id=trip, latitude=1000, longitude=112, accuracy=1, note='Invalid', photo=photo)
     | // Calls or declares seller.call with the shown arguments. Different inputs can change its result, selection or side effects.
 129 |     assert len(buyer.call('inbox')) >= 3
     | // Expects len(buyer.call('inbox')) >= 3. Changing the expected value changes what regression the test detects.
 130 |     buyer.call('read_inbox')
     | // Calls or declares buyer.call with the shown arguments. Different inputs can change its result, selection or side effects.
 131 |     assert all(int(item['is_read']) == 1 for item in buyer.call('inbox'))
     | // Expects all(int(item['is_read']) == 1 for item in buyer.call('inbox')). Changing the expected value changes what regression the test detects.
 132 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 133 |     # Two independent PHP processes race to buy the final unit.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 134 |     rival.call('topup', amount=500000, operation_key='rival-topup')
     | // Calls or declares rival.call with the shown arguments. Different inputs can change its result, selection or side effects.
 135 |     buyer.call('cart_set', product_id=product, quantity=1)
     | // Calls or declares buyer.call with the shown arguments. Different inputs can change its result, selection or side effects.
 136 |     rival.call('cart_set', product_id=product, quantity=1)
     | // Calls or declares rival.call with the shown arguments. Different inputs can change its result, selection or side effects.
 137 |     barrier = threading.Barrier(2)
     | // Updates barrier using threading.Barrier(2). Later reads see this changed value.
 138 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 139 |     # Attempts the same final unit from competing buyers. Only one checkout should succeed.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 140 |     def compete(client):
     | // Calls or declares compete with the shown arguments. Different inputs can change its result, selection or side effects.
 141 |         barrier.wait()
     | // Calls or declares barrier.wait with the shown arguments. Different inputs can change its result, selection or side effects.
 142 |         try:
     | // Continues the surrounding declaration or expression near barrier.wait(). This value or token is interpreted with the adjacent lines.
 143 |             client.call('checkout', operation_key='race')
     | // Calls or declares client.call with the shown arguments. Different inputs can change its result, selection or side effects.
 144 |             return 'success'
     | // Exits this function or callback with 'success'. Its caller uses this return value or depends on the early exit.
 145 |         except AssertionError as error:
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
 146 |             assert error.args[0][1] == 422, error
     | // Expects error.args[0][1] == 422, error. Changing the expected value changes what regression the test detects.
 147 |             return 'stock rejected'
     | // Exits this function or callback with 'stock rejected'. Its caller uses this return value or depends on the early exit.
 148 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 149 |     with ThreadPoolExecutor(max_workers=2) as pool:
     | // Provides with ThreadPoolExecutor(max_workers=2) as pool: to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 150 |         outcomes = list(pool.map(compete, [buyer, rival]))
     | // Updates outcomes using list(pool.map(compete, [buyer, rival])). Later reads see this changed value.
 151 |     assert sorted(outcomes) == ['stock rejected', 'success'], outcomes
     | // Expects sorted(outcomes) == ['stock rejected', 'success'], outcomes. Changing the expected value changes what regression the test detects.
 152 |     assert int(buyer.call('product', id=product)['stock']) == 0
     | // Expects int(buyer.call('product', id=product)['stock']) == 0. Changing the expected value changes what regression the test detects.
 153 |     total_balances = sum(int(client.call('wallet')['balance']) for client in [seller, buyer, rival])
     | // Updates total_balances using sum(int(client.call('wallet')['balance']) for client in [seller, buyer, rival]). Later reads see this changed value.
 154 |     assert total_balances == 1350000  # 1.5m top-up, 150k still held for the second order.
     | // Expects total_balances == 1350000  # 1.5m top-up, 150k still held for the second order.. Changing the expected value changes what regression the test detects.
 155 |     summary = seller.call('trip', id=trip)['summary']
     | // Updates summary using seller.call('trip', id=trip)['summary']. Later reads see this changed value.
 156 |     assert sum(int(item['quantity']) for item in summary) == 3
     | // Expects sum(int(item['quantity']) for item in summary) == 3. Changing the expected value changes what regression the test detects.
 157 |     seller.call('trip_status', id=trip, status='finished')
     | // Calls or declares seller.call with the shown arguments. Different inputs can change its result, selection or side effects.
 158 |     assert not buyer.call('catalog', destination=suffix)
     | // Expects not buyer.call('catalog', destination=suffix). Changing the expected value changes what regression the test detects.
 159 |     seller.call('checkin', expected=422, trip_id=trip, latitude=-7, longitude=112, accuracy=1, note='Late', photo=photo)
     | // Calls or declares seller.call with the shown arguments. Different inputs can change its result, selection or side effects.
 160 |     buyer.call('logout')
     | // Calls or declares buyer.call with the shown arguments. Different inputs can change its result, selection or side effects.
 161 |     buyer.call('me', expected=401)
     | // Calls or declares buyer.call with the shown arguments. Different inputs can change its result, selection or side effects.
 162 |     print('PASS: auth, roles, validation, images, filters, categories, requests, favorites, cart,')
     | // Calls or declares print with the shown arguments. Different inputs can change its result, selection or side effects.
 163 |     print('top-up/checkout/settlement idempotency, reviews, GPS, inbox, ownership, concurrent stock, balance conservation.')
     | // Calls or declares print with the shown arguments. Different inputs can change its result, selection or side effects.
 164 |     return suffix
     | // Exits this function or callback with suffix. Its caller uses this return value or depends on the early exit.
 165 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 166 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 167 | if __name__ == '__main__':
     | // Provides if __name__ == '__main__': to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 168 |     parser = argparse.ArgumentParser()
     | // Updates parser using argparse.ArgumentParser(). Later reads see this changed value.
 169 |     parser.add_argument('--url', default='http://127.0.0.1:8091')
     | // Calls or declares parser.add_argument with the shown arguments. Different inputs can change its result, selection or side effects.
 170 |     parser.add_argument('--second-url', default='http://127.0.0.1:8092')
     | // Calls or declares parser.add_argument with the shown arguments. Different inputs can change its result, selection or side effects.
 171 |     args = parser.parse_args()
     | // Updates args using parser.parse_args(). Later reads see this changed value.
 172 |     run(args.url, args.second_url)
     | // Calls or declares run with the shown arguments. Different inputs can change its result, selection or side effects.
````
