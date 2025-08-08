import { IsEnum, IsNotEmpty, IsNumber, IsString, IsDateString } from 'class-validator';
import { JobType } from '../enums/job-type.enum';
import { location } from '../enums/location-type.enum';

export class CreateJobDto {
  @IsString()
  @IsNotEmpty()
  job_title: string;

  @IsString()
  @IsNotEmpty()
  company_name: string;

  @IsEnum(JobType)
  type: JobType;

  @IsEnum(location)
  location: location;

  @IsNumber()
  salary_min: number;

  @IsNumber()
  salary_max: number;

  @IsDateString()
  deadline: string;

  @IsString()
  description: string;
}
