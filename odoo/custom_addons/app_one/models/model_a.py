# -*- coding: utf-8 -*-

from odoo import models, fields, api


class ModelA(models.Model):
    _name = 'app_one.model_a'
    _description = 'app_one.model_a'

    name = fields.Char()
    value = fields.Integer()
    value2 = fields.Float(compute="_value_pc", store=True)
    description = fields.Text()

    @api.depends('value')
    def _value_pc(self):
        for record in self:
            record.value2 = float(record.value) / 100
