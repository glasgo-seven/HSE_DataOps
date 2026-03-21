c.JupyterHub.bind_url = 'http://0.0.0.0:8000'
c.JupyterHub.authenticator_class = 'dummy'
c.DummyAuthenticator.password = 'admin'
c.Spawner.cmd = ['jupyter-lab']
c.Spawner.default_url = '/lab'