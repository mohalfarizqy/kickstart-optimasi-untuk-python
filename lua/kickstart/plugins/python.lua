 servers = {
        -- This is where you call it 'pylsp'
        pylsp = {
          settings = {
            pylsp = {
              plugins = {
                pycodestyle = { maxLineLength = 100 },
                -- You can disable plugins here if they conflict with none-ls
                flake8 = { enabled = false },
              },
            },
          },
        },
      }
