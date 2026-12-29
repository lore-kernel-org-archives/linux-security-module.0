Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.76
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798520814;
	b=bGtXbn+3B3ECLMSI0KEDqBKqWDAV/eiEyWBp/0CIF9nqeGhhKLlfPZm4Kg97o+83TLTJ
	 W7RSvGogwGu4bkHsnL2BusQloUSfiTRS7RaQ1mCFbz6Nt+QPSK/D4heRXA+3HSHuCNVcn
	 geTvngfhMzSsZMVED8kcX5zNykNxb9eoOzRl7JGeYU7pNx/Zrh2h7rThu3xGKhYDUWf4F
	 nNlVzjf4pLaSqoq+0rIsFme+LU0F9KS3mgYVwJzviM5T1fk/pEcFaSpE9+1F10qefjDsn
	 UkhcHHTzJYKJ1cLhLIhS/Hss6X21iYOwPushvVZVe7h0s5DviQY1xC6959orYCnKw0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520814;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=a1qO8kj9urNKNw+gW50X6BLylYdj9/pRqba3IgFLjGI=;
	b=CxKyIYC+TPbuYRIjlvLHUcCx0nu7VkI7orIDYbC5fl6t8D0BfC/VUspo4lsYwbPmyrJ4
	 S//wh3BQaY0hFxA3GdgBFtArj1h1K7SIZMBYiPb+kWOCHk7+LIratrf7xD5nnTPlkXaNd
	 Jkqlbp+doKlvFARW+VlruLaswAkzeEBsRgh3p3RTph8AUa1okDEQxMNSnCCSjuyANso8k
	 qNofEDJwe95RWyFZsXfqgE3EclVatkARP/2kjzIn+ZWJRafKpIQj5DjqRJMo2LxgeD5+b
	 rz+ei9nBemWTm4qEQGuOWBJHdiuNCFmDHvQM6XibxI8nlsZGOj/8NN78E7VL27JBkyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b="oKL//fdt";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.76
Received: from SY8PR01CU002.outbound.protection.outlook.com (mail-australiaeastazolkn19010076.outbound.protection.outlook.com [52.103.72.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04EA4606A31F;
	Tue, 29 Dec 2026 05:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04EA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=oKL//fdt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TrO0/xNHCba+i93wW14SgMacmxGTHYZT1z71x81DclVEU8rBzU0oBVW0SviFD0APCUF6zpM70T7/1CoMbFJ/FRCJN+daOz6ULD80+/4E0zw/6gObYniIVvbMwklcMBCIM/GNQAUUy+bqLiKYd02KmeHy65/9CbSw6mJmR9i4111PaugNt1Y2CzCXQ6EQE2aLLP3ReH6R92jhVrElWux2Tf7HZ8peqI5miHlb4qArK92fsyJ09LBrX7cp2asCVlto4lKhUb4AuFi2W+mzGu5I5wY7X6DjJqo6/cHSUxsU1dN6KQlnROLofLJ19+4Jt8ojIUzwMlDAIf7RaQcnJS0b4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a1qO8kj9urNKNw+gW50X6BLylYdj9/pRqba3IgFLjGI=;
 b=tdgYtDRgKb+lw6TgJMUqxEbqYr9/pZWKd/mAn0g+zhRmofvqgWpyybgIW9/CenrkF5LA03eI73noMD2O0BOpayYkeUhVx0swW7Yn3HnRjeBvQaCYxlCud8iAEAakHdSQo2x1hUvIbHdnuESHu6kOFN1rkH4F6seQ9E1asAOqhVX65ki5g9CyDlHMUESY98ipvOwX5TYI4Fmbx7EWrKoijV6xdZeuaIQFWWBmkDrqNXg/GrsdC+AJ08Qxkt51tzICUJEW4vOzpwqF7fTFvsHuV52S/CY5wn3BDGcHbeU3UwuN+aVIIHjEyifVdJ6uVlw3vbuSTSJkIzFGOhfHWjKGcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a1qO8kj9urNKNw+gW50X6BLylYdj9/pRqba3IgFLjGI=;
 b=oKL//fdtgTAsANd+QeE7ah9BOPCs6KVaMGfVEccodHpWnFQkI5So5TyoTO9vR7S5lhJD4D+fq9+VU7dRm2c9JbZKnxCdaxgVy8HLQf/yhY0W06VyR5KvP7tJl94xRjTmtRS9SwgGy/QtOM1rOTd7yTKG+VYWOi6aKM5+IrqR7KZ939W+Zf+L5JMpL2uB22NMBWGKXfPMdBGooIOldXrBLTvikJVA321RTUNZcgVQOyO8hx3itP8HjCgbuVWpik25eHjAWlRwmnNx1XjKQwMKiszY+ZD4ZZhhw9bzOt4Bla9+ezWzhagpZXQyNMLUmzB6krLQ7u3Rtg0KRXAcAsziWw==
Received: from SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:235::14)
 by MEUP300MB0122.AUSP300.PROD.OUTLOOK.COM (2603:10c6:220:21b::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 05:06:47 +0000
Received: from SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM
 ([fe80::6687:6015:33c:1d3]) by SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM
 ([fe80::6687:6015:33c:1d3%4]) with mapi id 15.21.0755.012; Tue, 29 Dec 2026
 05:06:47 +0000
Message-ID:
 <SY7P300MB019826E4796393551CCA3D32C121A@SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM>
Date: Tue, 29 Dec 2026 16:06:43 +1100
User-Agent: Mozilla Thunderbird
Content-Language: en-GB
To: =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org,
 landlock@lists.linux.dev
From: Heath Luke Sims <sims39@hotmail.com>
Subject: [PATCH] selftests/landlock: Avoid overmounting /tmp in cap_test
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SY5PR01CA0023.ausprd01.prod.outlook.com
 (2603:10c6:10:1f9::7) To SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:235::14)
X-Microsoft-Original-Message-ID:
 <3b6ac53d-8867-45d5-9fbf-37e4a71d40c2@hotmail.com>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY7P300MB0198:EE_|MEUP300MB0122:EE_
X-MS-Office365-Filtering-Correlation-Id: ed48ebf1-8d24-4f71-1140-08df656989bb
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|12121999013|37011999003|55001999006|24021099003|15080799012|23021999003|16041099003|4140399003|25010399006|41001999006|19110799012|8060799015|6090799003|5072599009|5062599005|261223233016899003|40105399003|53005399003|1602099012|4302099013|440099028|26104999009|3412199025|10035399007;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?RmZZdTFZVzA1SktHNnFONHRhTi8rckZLRmpEa0lkN3FGeXhGVDBxM3BUL2Rr?=
 =?utf-8?B?STVaanBYZ0FNRUhLdDhzRFNFNndhM1lSUm5OYm5Kck9zMU5zcjd3ZWhyMWxD?=
 =?utf-8?B?MGMzV1ZGWEw1OTRDSG5PaWJMWkJla3k3bGFYbExHcGRDclp4UGpHRDR6NHVI?=
 =?utf-8?B?T3FWbjRkNC9XWnZ1ZDRuT2RGb00yUE1BT2JPR3I5ZFBKZkRXenRWTnc2elRh?=
 =?utf-8?B?U3ZvK0N4WDVHL0tFdjNFNkt5Sk9WOHhLN1plSmRkL0s2SGpibkVjZUpNYmdO?=
 =?utf-8?B?R21EM05Ub0RIbXVzWGxCZjNQbUpYbGJNTTdNRDlnckdIK0R0OEg4RzRLem0z?=
 =?utf-8?B?VWxyRUhOK1hBaFBCVnJZOS9HS1FQbkdiZVBKMmZBRDVrTUN4VGE0dm9oSkdh?=
 =?utf-8?B?ZUJ6QVV5NlhaZERwMHg1eVdqYUl4RjFmajRwK2dxc3Qra1VsaitGQ3FMQlVL?=
 =?utf-8?B?TnVEY3E3c1I4VTFRLy94anBiOFRZVFV1eXNRWHpIbU4yOGtCOXUwb2pVWERa?=
 =?utf-8?B?ZjFESWJZSGVDbm1ZVGxNNjFSdmVxdmE3LzFrcnJrL2pSWkNkM2hlUFFYNE8z?=
 =?utf-8?B?MTVadjRuRXRnZVgvbjlGMEFzRkV1K250S0pyY2dUbDNDaVUzdkNOQm0wdGZQ?=
 =?utf-8?B?QnMvVmc0K0hhQUthczVHVE42ODdKV0xpZmFkcGtGSko2T1lDbm9uQ3hpWkNM?=
 =?utf-8?B?Q1hoNm1pTytiNWZGVlhycnJGRlR3c1hJWDZhZUxCMExveGFZVXRvNVByc1pR?=
 =?utf-8?B?RjhPejlOT0lYL0pnaWxPeUMwUlFVNjgxK1BpUFpNU2VKRFZPSUd1OXo1NzVn?=
 =?utf-8?B?RWlJWERwNzNwOVdqd2MvclhnRDZEUHJ5S3Q1Y3A3eWI4eGZpYjIwQ0NPZk85?=
 =?utf-8?B?MzMxSW9hbkxmbjV2SGtqeHhwZ2dLcGNmTjl1TCtPMkJpY0k5WU81QWw1a2Yv?=
 =?utf-8?B?b1F4S3l1dlFZTmQrY25rOEtQVXZKaXRrckowcjhrRExPdEREM0FnbUQ1ZVFu?=
 =?utf-8?B?UjQ4RjJid0ZiZHpXVFBKT1NDV1lJYTVvcThzSFBsMzJxMmZJSlgxeGFLQUFU?=
 =?utf-8?B?OGZCZ2REUzBZTTIxWW1kY2owMUtsaGErVnA3VElWeEhOVHlGQkpPRkFISXhU?=
 =?utf-8?B?K3ZaeGoxTVRpa3kyaE5yY1NBRDVRMDhndEhLSW5DNXBqSFd4SGltbDNNMDlk?=
 =?utf-8?B?ckxHYmhaOWdLVmgyVURBcTl6a1JVak9jQ2NIWVNLVUVwUmtDaHRBd3FBclNn?=
 =?utf-8?B?WEVmaGZHRDduc1gxSDFaSE9NS2ZaOW9Eak45VnlMY0pJcm9IUkdXNE5aUEJK?=
 =?utf-8?B?Uk55M2RDWm84UWhiTm5Fem5nNEpjL1J1cWNYZ1hnSWdoaWhISVJpb1ZqWVQ1?=
 =?utf-8?B?eGc4aDRWZFBmaTZBUVZyWmRacWtmN0UwdE85aUJESkZHMnRtNElTQXRuUldL?=
 =?utf-8?B?QlRGbGwxeVcrQTVkZTRMYW9SN2Y1TG9uQ1d2Wklna2pqNDRvWDdWZ2phdGtF?=
 =?utf-8?B?V1NNNk4rTUc0SDErQWxFbVpBZm02Y2dTbFNpNlVCVUlhV0JCWnU4OUk0aWhI?=
 =?utf-8?Q?LE33wlVJmRtNg1n0e9lGVkymHjXWcgA2yqVaQ1PfviMNZx?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aVlJQm5naFlJV1ZyTWpjc1lnMXpmVm1BcTRRL25YWmNNQkFBZkRKdjBVWWt4?=
 =?utf-8?B?QUdqcnpYSSs5WVZNaGp3Q2t6c1dWWDFBNEZ6UmhNdFhMeEdiV0ZiL2NMZmV4?=
 =?utf-8?B?blVXUVRyYk9xMC91d0lUUktKekp6TmpxYVd1QXV3ZWNqZkE2THE5UWcrNzl2?=
 =?utf-8?B?R1RLZkE0V2ZLU1FqZjc2UFhOWURzcjNPamwyNCtTTk0wRDNNR2hVdkh6empR?=
 =?utf-8?B?V3pqTUFYU3ZWZE5sTHpMMjYyVld3MW9yVEFnRXNTNDJqS00rQ0QxSjUxZDFF?=
 =?utf-8?B?U1NnUk9SeVlKWXJnc1V3S2trN2dQZTYxTWhYRGJXMTJKZ3NEWlpvREJBUS9H?=
 =?utf-8?B?NWw2TU0xcjZrdWI2VEwxY1A1VXZ1WXIyVUNtWFZ4Qzlpd1N0SmNBWllKajhI?=
 =?utf-8?B?NTgrYUw2UmIrZ2ZvN2V3WlEyRHUzTGFzSGtFMmVJck1BL25kc3UvQmJSTUEz?=
 =?utf-8?B?VkVObml0cjMwbFdYNWUzNitCdEZvKzAvaFNuYlhuajBkemNLVDJpd0VWTy95?=
 =?utf-8?B?a21KLzBBRFJVTmxjeFZYZFRBQlNia3pTcGlEamhNWEQwQTFSelltbC9LY1Ji?=
 =?utf-8?B?T2hReGZMZk5YZFQ2U1ZkM1kzSFZoZk5kT2hRVEtOaHdEb1N6RURJYlhQUTBN?=
 =?utf-8?B?MTZra1dncWk2dGxPUEdML3NEU3QvcWtRZ3JhTng5d05naHVDV3EzM0J5TjU1?=
 =?utf-8?B?em9UdkJGVzkxcWFTMXhFVm5qZ08vNS9uelRoUlhFNXN2eE04c3AwTFRzRUpr?=
 =?utf-8?B?NFhqZncvWUp6UlRXTGFFMEwxUUZwcXRXakRzV29hUi8zeVo4bTg5NFFwQXFt?=
 =?utf-8?B?ZS9hRWIybi9lcU5yRlJ2cm83d2NzV1J3WGtjNXQybE1zYnV5Mm1BeFRucnB2?=
 =?utf-8?B?ck9uMnpvUWhIdGNWczNnKzh3bGJEZC9oQ0Iwb1cxbjdDYTlFOGdtMFR2TDZp?=
 =?utf-8?B?SXBPdjlZNHBEeVdIeGZrZE9nNkNjaDBHMW9tYzBpckdTWHRES0tiTEozcFlI?=
 =?utf-8?B?dnl4bVFvV1pvdDcyeStBSWVQTmFGZzNKUnZoSkNHNXpheFZMdVNsajgzL3Q4?=
 =?utf-8?B?TEZUTDFZRVRIaHRVK3BsTE5jSGtHaE9YSzBMWSs4TnVkQml5S0Z4SlNMc2Va?=
 =?utf-8?B?TytrYVNhTzJnejB0a2JIQk0yeUt3MjhmT0xvdmUxeEN1UzFlQWJ2OFhCd05V?=
 =?utf-8?B?ZTM0S2tSL0pWM2FUVTloOWQyZDZEanZ6WDQ0dFhWazNXWXFKbTFRTjliM0RI?=
 =?utf-8?B?cUl3eVVrZE9oNWszaWhMdlVTMDVFRUszbVYxY3Rzd2RqdE95YjI2d1pPMktm?=
 =?utf-8?B?MjlnSGV4M05mYnBONmF0UWhXZzNmQmliL0k1N0JVKy9sM2RINXhDdER5eWJ4?=
 =?utf-8?B?YmZpckNGMFRhYXg0a25OYlMwMXAwVXZvcUY3OGxPM0V5Wk81cVZpWHc2TUo5?=
 =?utf-8?B?VjRkZk5HcG1nRjVjVnVuVnpiU1dIZ0FkK2VHZkpHbFY4S0xhdEtudCtmMCtU?=
 =?utf-8?B?VVpoRldkUEhTY0tSdWJyREhGcUUrL09nRXR3TUNrSGVlT0Y0SVBXSFJMdTgx?=
 =?utf-8?B?L2tpcmtGYUlJRFFUNEViRUpoaDhUcEgwWUV3L3U2VzljU1dVbWtPM0xpaHhN?=
 =?utf-8?B?NldpYlhiWFIxVmNyY3ZnWUhSTWpJVlZJVGREa295MHdsRU1YQlhRa1czdWNz?=
 =?utf-8?B?LzRvNUt3eUxUdlc4bEhJbXhtTWpLQ0N2czBmS1NpaXFBd3NsWExRRHZCNUM4?=
 =?utf-8?B?MytZaEVpL1ZVNzdtQldlMWFReDVmc01QeDhsR0lBT1pHTjBXUXYwcE5WdjNk?=
 =?utf-8?B?S0RRMXdtdHVKNmxRSWZZbUwyMGxGcTRJRktYaGVkaGJUbEFDaUVrT3BROUlX?=
 =?utf-8?Q?DEf2WOO9UcCHU?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4606f.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: ed48ebf1-8d24-4f71-1140-08df656989bb
X-MS-Exchange-CrossTenant-AuthSource: SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 05:06:46.9352
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MEUP300MB0122

When cap_test is run from a path under /tmp (for example
/tmp/ll/cap_test, a common layout in minimal VM or initramfs runs),
cap_audit.noaudit_probe_not_logged breaks kernel audit cleanup for
subsequent tests.

FIXTURE_SETUP(cap_audit) installs a global AUDIT_FILTER_EXCLUDE rule
matching AUDIT_EXE != <readlink("/proc/self/exe")>.  Inside
noaudit_probe_not_logged, the test unshares the mount namespace and
mounts a private tmpfs over /tmp to create a file with a trusted.* xattr
and exercise simple_xattr_list()'s ns_capable_noaudit(CAP_SYS_ADMIN)
check.

When FIXTURE_TEARDOWN(cap_audit) runs in the same test process (on
normal exit or on a mid-test ASSERT_* failure), /tmp is still
overmounted and hides the running executable.  audit_cleanup() calls
audit_filter_exe(..., AUDIT_DEL_RULE) and intentionally ignores -ENOENT,
leaving the global AUDIT_FILTER_EXCLUDE rule stranded in the kernel.
A second cap_test run then fails in FIXTURE_SETUP(cap_audit) with
-EEXIST, and subsequent audit selftests in other binaries fail with
-EAGAIN because the stranded rule drops their audit records.

Calling umount("/tmp") at the end of the test does not fix this:
enforce_ruleset() denies CAP_SYS_ADMIN so umount() fails with EPERM, and
mid-test ASSERT_* failures bypass end-of-test cleanup.

Replace the /tmp overmounts in both cap_audit.noaudit_probe_not_logged
and exercise_cap_trace_denial() with a shared
create_tmpfs_trusted_xattr_file() helper backed by memfd_create()
(MFD_CLOEXEC).  memfd_create() allocates a tmpfs/shmem inode (enabled
via CONFIG_TMPFS -> select MEMFD_CREATE and already used unconditionally
in fs_test.c), preserving the exact shmem_listxattr() ->
simple_xattr_list() -> ns_capable_noaudit(CAP_SYS_ADMIN) test path
without modifying the mount namespace or adding headers.  If fsetxattr()
fails, the helper logs the error and closes the memfd before asserting.

I directed the investigation, reviewed the proposed fix and
prepared this submission. Root-cause analysis, patch drafting,
commit-message drafting and validation harness scripting were
performed with AI assistance (Antigravity and ChatGPT).

Fixes: 5dcf1c85771d ("selftests/landlock: Add capability restriction tests")
Signed-off-by: Heath Sims <sims39@hotmail.com>
---
Notes for reviewers:
- Target tree: mic/linux branch next
  (https://git.kernel.org/pub/scm/linux/kernel/git/mic/linux.git)
- Independent of Günther Noack's pending "[PATCH v4 0/7] landlock:
  Selftest fixes and cleanups"; applies cleanly both directly on
  mic/next (72f1b2f6248c) and on top of v4, as well as torvalds/master
  (a79543c10b).
- Validation (native x86_64, 2-vCPU SMP on mic/next 72f1b2f6248c with
  CONFIG_KEYS=y, CONFIG_AF_UNIX_OOB=y, CONFIG_TMPFS_XATTR=y,
  CONFIG_AUDIT=y, CONFIG_FTRACE=y):
  - Before fix (from /tmp): cap_test passed 37/37 while stranding 1
    AUDIT_FILTER_EXCLUDE rule; 2nd cap_test (-r cap_audit.denied) failed
    with -EEXIST; full 13-binary suite had 132 cascading audit failures
    (951 pass / 132 fail / 6 skip of 1,089).  Pre- and post-sandbox
    ASSERT abort probes also each stranded 1 audit rule.
  - After fix (from /tmp and /opt): full 13-binary Landlock selftest
    suite passed with 0 failures from both /tmp (1,083 pass / 0 fail /
    6 skip) and /opt (1,084 pass / 0 fail / 5 skip; skips are UML-only
    layout3_fs.hostfs.* and one trace.enforce_abort signal-race skip);
    2nd cap_test passed 1/1; 5/5 consecutive cap_test runs from /tmp
    passed 37/37 with 0 audit rules and audit enabled=0 verified via
    NETLINK_AUDIT (AUDIT_GET + AUDIT_LIST_RULES).  Targeted check under
    vm.memfd_noexec=2 from /tmp also passed both noaudit tests with 0
    audit rules remaining.
  - Failure-path probes (from /tmp): pre-sandbox ASSERT, post-sandbox
    ASSERT, and simulated fsetxattr() failure (-EOPNOTSUPP) inside
    create_tmpfs_trusted_xattr_file() all left 0 audit rules and audit
    enabled=0 (verified via NETLINK_AUDIT).  The simulated fsetxattr()
    failure probe also verified 0 leaked FDs across the helper failure
    path (open fd count before helper == open fd count in
    FIXTURE_TEARDOWN: 5 == 5) and logged strerror(EOPNOTSUPP).
  - Build & style: checkpatch.pl --strict clean (0 errors, 0 warnings,
    0 checks); gcc -Wall -Werror -O2 clean; 0 added -Wall -Wextra
    warnings (22 before, 22 after).

 tools/testing/selftests/landlock/cap_test.c | 37 +++++++++++++++------
 1 file changed, 26 insertions(+), 11 deletions(-)

diff --git a/tools/testing/selftests/landlock/cap_test.c b/tools/testing/selftests/landlock/cap_test.c
index 0bc248cab5..e0df3ad501 100644
--- a/tools/testing/selftests/landlock/cap_test.c
+++ b/tools/testing/selftests/landlock/cap_test.c
@@ -36,6 +36,29 @@ static bool list_has_xattr(const char *list, ssize_t len, const char *name)
 	return false;
 }
 
+/*
+ * Creates a tmpfs-backed memfd holding a trusted.* xattr.  Using a memfd
+ * avoids overmounting /tmp, which would hide the test binary when run from
+ * under /tmp and break audit_cleanup().
+ */
+static int
+create_tmpfs_trusted_xattr_file(struct __test_metadata *const _metadata)
+{
+	int fd, err;
+
+	fd = memfd_create("landlock_test", MFD_CLOEXEC);
+	ASSERT_LE(0, fd);
+
+	err = fsetxattr(fd, "trusted.landlock_test", "x", 1, 0);
+	if (err) {
+		TH_LOG("Failed to set trusted xattr: %s", strerror(errno));
+		EXPECT_EQ(0, close(fd));
+		ASSERT_EQ(0, err);
+	}
+
+	return fd;
+}
+
 static int create_cap_ruleset(void)
 {
 	const struct landlock_ruleset_attr attr = {
@@ -1414,16 +1437,11 @@ TEST_F(cap_audit, noaudit_probe_not_logged)
 	ssize_t len;
 
 	/*
-	 * Private tmpfs holding a trusted.* xattr so its listxattr(2)
+	 * tmpfs-backed memfd holding a trusted.* xattr so its listxattr(2)
 	 * visibility depends only on the CAP_SYS_ADMIN noaudit probe.
 	 */
 	set_cap(_metadata, CAP_SYS_ADMIN);
-	ASSERT_EQ(0, unshare(CLONE_NEWNS));
-	ASSERT_EQ(0, mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL));
-	ASSERT_EQ(0, mount("test", "/tmp", "tmpfs", 0, NULL));
-	fd = open("/tmp/f", O_CREAT | O_RDWR | O_CLOEXEC, 0600);
-	ASSERT_LE(0, fd);
-	ASSERT_EQ(0, fsetxattr(fd, "trusted.landlock_test", "x", 1, 0));
+	fd = create_tmpfs_trusted_xattr_file(_metadata);
 
 	/* Baseline: with CAP_SYS_ADMIN, the trusted xattr is listed. */
 	len = flistxattr(fd, list, sizeof(list));
@@ -1638,10 +1656,7 @@ static void exercise_cap_trace_denial(struct __test_metadata *const _metadata,
 	if (kind == CAP_TRACE_DENY_NOAUDIT) {
 		set_cap(_metadata, CAP_SYS_ADMIN);
 		set_cap(_metadata, CAP_SYS_CHROOT);
-		ASSERT_EQ(0, mount("test", "/tmp", "tmpfs", 0, NULL));
-		fd = open("/tmp/f", O_CREAT | O_RDWR | O_CLOEXEC, 0600);
-		ASSERT_LE(0, fd);
-		ASSERT_EQ(0, fsetxattr(fd, "trusted.landlock_test", "x", 1, 0));
+		fd = create_tmpfs_trusted_xattr_file(_metadata);
 
 		/* Baseline: CAP_SYS_ADMIN exposes the trusted xattr. */
 		len = flistxattr(fd, list, sizeof(list));

base-commit: 72f1b2f6248c1dad29624e0eee904310fce09adf
-- 
2.53.0

