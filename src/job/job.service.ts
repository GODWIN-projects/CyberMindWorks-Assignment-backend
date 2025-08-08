import { Injectable } from '@nestjs/common';
import { PrismaService } from '../prisma/prisma.service';
import { CreateJobDto } from './dto/create-job.dto';

@Injectable()
export class JobService {
  constructor(private readonly prisma: PrismaService) {}

 async create(createJobDto: CreateJobDto) {
    return this.prisma.jobOpening.create({
      data: {
        ...createJobDto,
        deadline: new Date(createJobDto.deadline),
      },
    });
  }

  async findall(){
    return this.prisma.jobOpening.findMany()
  }
}
