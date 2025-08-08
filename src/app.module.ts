import { Module } from '@nestjs/common';
import { PrismaService } from './prisma/prisma.service';
import { JobModule } from './job/job.module';

@Module({
  imports: [JobModule],
})
export class AppModule {}
