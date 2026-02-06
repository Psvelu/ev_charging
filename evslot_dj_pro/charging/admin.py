
from django.contrib import admin
from .models import (
    EVAdmin, EVRegister, EVStation, EVBooking
)

admin.site.register(EVAdmin)
admin.site.register(EVRegister)
admin.site.register(EVStation)
admin.site.register(EVBooking)
