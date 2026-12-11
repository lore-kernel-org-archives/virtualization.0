Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797010044;
	b=3Wb/7bgWxf3TZb6q6+/diFVejZiA7zOqFMp8Ih5Jpoq9UhfN9bjLf4NVa0brrLPKKIdp
	 f9lkFyvxjFq1gtIHiNkja9a5uBWv9r2f0KGTstbeDGPhowDy/M9HTd55Tk92sv4RFImPi
	 QNIFn2naDTdd2r9kJKJdHtOkAHKnwPWQprp1oyed4CdNvzvrVcZlFR+r6QIDuYK7l4Gkw
	 Q0EASexlGkEQ+Yz9Y1JIIbbDnE18Hla57BlmwOAwpX2xj4vHtwCHZr1PMsfRiJBMBSGN+
	 F3V1N+3ME6LEeYF+HTM+mU5NWOQF8Vy07uM7UmIfJXUqvrkbdy9pGL+1Rtm3JJVj7IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010044;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:In-Reply-To:References:Date:Content-Type:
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
	bh=krqyeYsGXubrytVxtx92RsVYYfUkVwROFcI+o+J7wb0=;
	b=EB0YTOdTUz9KwKwlxDE3+6f7VPOgr1JXNS9SWQU3Fj5YZD0rPmQOn9ZduH4EmXZU36lJ
	 V3JsTdlH064zsHppNi5uLcZ+LmEjbVvIBOCQrBxZYh8bJVeZ2m8MtfR1V1qsjlsuf2ZUP
	 qfVbbIjgY+8p2D+xdkopDnsH87xuHbxc3XIMKzzAiTdWEW2kOV0sO7qnFLAoN6Ng+hKYC
	 FOXSoYmi0+pQ5v9z0be4oqTTwzIR3ZoS+J67IFJu3TX2UetSWU6Nx3ggFC1jzHiPsUmTT
	 3hm/3KmrqxGLuCIDhBaaSoG9ltq2xjzY+wvlwTnYb0FJeE0p9/14wJIqBs5MrGmsVtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=MA3PzpUU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.23
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010023.outbound.protection.outlook.com [52.103.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E386606A32D
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 17:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E386606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=MA3PzpUU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B1tJbqeGIUvR0JvE8XuaYHtkMtqr8YP8wNFMYx7rXrwKz+Iu+oNTQqerQcVxYKIkcOMIeEMuhfK021KVG8krwS2vTsgDsyIqNPjxmP5aKnY76PlXHzZ00d5MheB0XZ89Z+iRMnHG+WTA9MYTHQLm3zrk22i+BreZ7x5XkVNfQ6J79pIY4Jmoojst/W7QdvU3JapJxdhFZR5GgimEC+O58LXFHyy6IMtREXU+eLebLLHqatvt97+L40W6b6kLtXGbWbVcF6LArvUy3P+PypbtwpS0bgmlHwTmga6Z2hXBb2WJ4y71tDAhBNZ4i9SdGNPdRauAUpZGx+RPrFatqvJtUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=krqyeYsGXubrytVxtx92RsVYYfUkVwROFcI+o+J7wb0=;
 b=zExxZgerQKJ3XSZe/EDOvSJZh7NPVKRWSb6ZU57W3DNiT0ENYZnqCCKy+guILiEHUdcE+Y+x0o8A0M6d6d8HF7FQKAiVtmylLTDnbJKG9Ui8t9RHzgaPu60vw63F9dbIZl44ILpVtxKuvs+B6pVe0uk1E7ZNrBl0UwjK1nUVre+5FqPo/5+2o00lyEECdKq/8ZSGr1qfGtfpgCU8hxnT9IR3E/h+jyqtaZQOxLUcsnB6p19uA+SLpzx9AGY36xRTwcRaL0a/NEsuuE3uoAghYPRWWTtKbShUfw+N8zAOaNo3PoL9zptWA7ok081XxGIIPZLz8Mk2ou1sKdpEeNG+ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=krqyeYsGXubrytVxtx92RsVYYfUkVwROFcI+o+J7wb0=;
 b=MA3PzpUUZtTixBxpJXUCzxQFplHjPTue1dbYEXgA9e4E5p8G2VdKfI2UbDUPhBR78MwSrH1EAOCZL5h3NGpPu5mt16NydMGeI2lASlmZVojJ2T/ECe7xb3pndhySeDqkRpJr3Vfj1h5qaQjrPcFtYNnIj7aZQ5A3UVhNTWlnqThFPdJoJzIHk68XOibKLkqbuziY3vTclzK/IO2tdY0m3ueIYl29EQTa662Q2LaYq73Sf/MjQ+BhD8PALzSmIfK9RuGBDYcN4F2nBgu1mGwrSJ7B/v2YlbLFefK6jjGwG7R3Dhs/i3oHDHA8Rw18CUSVMQhS8B3uzdTfcii7Wy3z5A==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TYWPR01MB11137.jpnprd01.prod.outlook.com (2603:1096:400:3f4::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 17:27:14 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 17:27:14 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH v2] virtio: console: fix use-after-free after failed restore
Message-ID:
 <OS3PR01MB10251322F3A3509BD10C03B60E7532@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <physicalmtea@gmail.com>
Cc: <mst@redhat.com>, <amit@kernel.org>, 
	<arnd@arndb.de>, <gregkh@linuxfoundation.org>, 
	<virtualization@lists.linux.dev>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261211042721.28865-1-physicalmtea@gmail.com>
References: <20261211042721.28865-1-physicalmtea@gmail.com>
Date: Fri, 11 Dec 2026 17:27:11 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TPYP295CA0033.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:7::17) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <ed9af39e-205f-430f-97de-d8f927a060a5@milk.local>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TYWPR01MB11137:EE_
X-MS-Office365-Filtering-Correlation-Id: 4747589a-8ed4-485a-71c7-08df57abff32
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|19110799012|22091999003|24121999003|25031999004|6090799003|41001999006|23021999003|15080799012|5072599009|8060799015|24021099003|55001999006|25010399006|51005399006|4140399003|4302099013|3412199025|440099028|1602099012|11031999003|12091999003|40105399003|10035399007|30101999006;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?K296bzlrVVRyOFBCVVYycFMwcFB1dFowYm4raVlNWDRFb0lQUmdhNVhPTnZ3?=
 =?utf-8?B?WWd4MjRPYThuOVFWbkhGRFN0Wm9xVVVvVHhwQk93anNtbEM4REhwWTVHVVQ0?=
 =?utf-8?B?OHdNY29jejZUSHM0dlcrLzNYVk9pdHByb3NLbVFLeUR3QkVjdjZlM0w3MW1n?=
 =?utf-8?B?OFlOTGFLa1p2TUZSU05PQU1MVWRTT2hhd3g3M2FCcE5LQm1qdHU5U0MzM0Fy?=
 =?utf-8?B?QlFIeEh4WHdCQUMwbHJ1SUF5M0YxVDBxeTlkZTdlWGI2MHVBd3BLeGFlWnNu?=
 =?utf-8?B?Y05kVkxNdHVSaVVCQzhhWUpTSzJ5SnhwaEtkOExFTDVmejlnMHlQZmMwOXRM?=
 =?utf-8?B?L2tQT1d2N2lzV2FYaWI1R2h2aVBUbXZMa3ViYkNhcnNVcnZhYmQ1N21hT3VM?=
 =?utf-8?B?Zjd5MHpTanRvbU54UkpHQWtuV040dW1tZWxqemRvYjJyL0V1US9GUGNFbFMz?=
 =?utf-8?B?Nm1Ld3JHdVZ5VXlLdlRCNDFhNWZWbk5uS0pMN2t3Qm0zdkNtZWZWd0l4eGEv?=
 =?utf-8?B?L2RIMDlVKzdrd3N0ZlR0bFBxRUJqQ3RsS1prbW12Nm52R2ZzditsblFiTGdu?=
 =?utf-8?B?d2xSa0V6eHNIbE9qSFp2OGVNeW13L2E5TEtVVzBpZDEwZUxGS3RFekVwNkts?=
 =?utf-8?B?dEc0U2dSNjRXYmNSRnRBS1VGN3ExRmh1K2Y4OXg1TGF6Uk9LRStqcEdGSXhV?=
 =?utf-8?B?VStjVnlSQlYzdzhjalJ2WjUvNFFoVWNWTDhheW1hNTM4bE9abkVJdGNoalh0?=
 =?utf-8?B?QVVCSGJ2K2JQeE5JREo5N054ZUpicC91aEs5aytGK1g3QU0ySlZ3L0xZSWtX?=
 =?utf-8?B?dy92NnlwWnJNWWtMMmdJZlR5S0hiT0t3QnVhbjBwV1JoOG02WUE0V1U5U0RK?=
 =?utf-8?B?a2RUR2lXTlgzYU9xM3hiY1BoZVNtRFRVTFhwM01tbjAzczhQNXVvbWpLNHZJ?=
 =?utf-8?B?RC9vTTRTYW5KVHBTZ0JYRFB4VjRsWHE3MlhCOXU4cktMcFh3M0JPdUdMUkZQ?=
 =?utf-8?B?UFIzbTEvMmZaTmxmSFNGUFNHWDYvbmFhTHRTblpFRDloNVdIVjdVOEI2eXh2?=
 =?utf-8?B?WTQ2TDZLSE9kWWxlRkU3cEllbjEvb0V0Rk9yZ0UwV2lIcW5IeWQ4dnFyZVlo?=
 =?utf-8?B?VklMQ2NJSDliUllSRnhGbE5sR0xyajV2Z0pLNTZOZjVhdXpkd09QVDBIbUJ5?=
 =?utf-8?B?eis1R08rYWlJa05iTGFnM0VlYlpyMHdrS3kycVdqSDYrY3JkUU9MdUdsMnJJ?=
 =?utf-8?B?UkJhSkthUzBvYlZDaytWUmFzQlZGVjJNRHk4Ym1qcSs0amZqdXJLVlpacEg5?=
 =?utf-8?B?SEtMa3NNdXQwL3BlMncwekZTRFgrVS9sU1dEeHNnbEpPaTZTb2dPT1FGWkFp?=
 =?utf-8?B?dm9NTkk5Nzg2TWFscjhlSWx3WjVxNGF4cmpSLzVObkNlNmZUVVdPZmJsMWxw?=
 =?utf-8?B?ekYzZEJZdFFQOFd1Z2d2RjNLL0FqckQ1TVhOZ1J1ekdZSzU0eXd0WW54bjJj?=
 =?utf-8?B?M1pIREJaZ0g1blVIb3NEQzBDdEpUUTFpTHNRclVqYmtQc3Y3SVdhSWRhZEdO?=
 =?utf-8?B?MW1rcXJXTmFXV0NDSFlBemJXZjd4ZWVwSUdBUGxyWnFlckVXamhXSFRSdWlZ?=
 =?utf-8?B?RTR5U1krNkExVGVrQ1lSeHVXeWFFanJIc3VuWk1tbTJvSEsyYklKbjA2cTJC?=
 =?utf-8?Q?aj5FU9TI/K4v4LmycRSB?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?LzZVdmFqdFNMNXlvaFpUVy9VUkNaVUltU3ZCNzNyeE1wSzhlRXBwU3NKbE5U?=
 =?utf-8?B?OUx5aWpUeG1HZUU4R0FSS0ZGQThXU2VUR3c4dVVxTkwzSEFlYzQ3Rjg1czFX?=
 =?utf-8?B?cDRZcEhiQ1ZKeUs1VnpPSDRmVzg0cHNwazJBVUlmMW9mVjlPbzlveTF3Vzhq?=
 =?utf-8?B?MU9kd2YyWG03OUh5UjhYYURML1AvNk1MakRpNFpCUUw5djl6T1IrcnJZUWI4?=
 =?utf-8?B?bXVjT3RvTjZyUU1meWxHUEVKT1hmRGk5Szh1bGthQTFpTzE1TWJGVzZnVWcx?=
 =?utf-8?B?VTNKMm16L0wvRmdnbmlxR3lUUjJGOGFUdTFlV0lORnU2ME5Remo1RjRxNDE0?=
 =?utf-8?B?OGxlSjRZYnVrMWQ5UmNJRHNQeEFEaDV5cE5adEhzUlJqMGNVRGlIYkg5RHRD?=
 =?utf-8?B?QkxqTHZWVS9HeVZvK3FTZGRBQ1lPdXFieFFWTFJzVkxINjl0c3UxRFJKdGtN?=
 =?utf-8?B?MHRGTDhlcGx4cHE5NFZOVDdxbVpPMkhjTFhROVpiZ0ZvdUVQQlY5MitFQ1hQ?=
 =?utf-8?B?OUdsOHlqTklNbGNiWkFneGozZG1aVDhNWFZJbnNkRHJwZGpzWXloZHdCeE83?=
 =?utf-8?B?OENIT0RiU29sTkc1Uk1hQ0ZsOEFVQmNTWnU0ejd4VDBmeXRJNnRhWXhZN0Y4?=
 =?utf-8?B?OE1yUGVNeHBKQjUvbjBvbTV3eVVpN3hWcTEvS1F6ZVhvWHZCSG94RmdHU3o2?=
 =?utf-8?B?bnMzNmt5OTEyeW1jbXVLM3NhbWtFSm4zSDVVR3JlQ2tBOFMwenQ5VGx0RW5q?=
 =?utf-8?B?ZEdzNWNPREdOQ3J4QW5OSTFHcnVPUUtBY0Joazg2YTNTd2tHTllzS24rU0Mx?=
 =?utf-8?B?VEtoWUJvMlloeFovbnlJMDV2bU9BcHFZTllYM1pRZkR6c0NjLy9CUmRiRDUr?=
 =?utf-8?B?S09QcFN5d1dVRzJaTFkzOUdaaDRTaFN3TSthK1d4K1ZGYXA4UlpGUm1VSmFL?=
 =?utf-8?B?QzRoNDVLMml3VERHcjFQTll4OGNkOHEvd25CYjF5b2FLQ0tzQ1FqUEZaOXNa?=
 =?utf-8?B?dGRoQWhBMWsybDkrbFJGYnQ3bUpYSElMc05DTndmc3V4cVV3ZERTVDEvaHVS?=
 =?utf-8?B?YXpPdHhlTGI4ZndZQ1dDRkovQnc2RktZUkh4WFBGcitJd09Rejd0eFRwNkVO?=
 =?utf-8?B?ZGV0YXNIendGOTVRUStmcFRPQTVwWTVlRUMxbm1lbXhqdkNqajlpR0h4NHpJ?=
 =?utf-8?B?dS9pU1pvaml5cHFFNWI3TFg5YlRKeFE2S3pESzhEb2RPTzYwa1U3Ni9lSk5T?=
 =?utf-8?B?V3pWRUtuQk1EM2tQckQ5YXI0Zkc2b3c5VDhIZzY3enhYWHM3RnRmdUc2eWVl?=
 =?utf-8?B?UVpKRnVRTUdYa1RKUHB0Q2x5ajRwMVhvSnArTTFaRTVCVXVtVlZQWFhkcCt2?=
 =?utf-8?B?ZjRnTG5QaWhubitlR0VXQVh5K0loL1BmOFV6MGR6OGR0Z0ZPM2RkdldWTUkw?=
 =?utf-8?B?NnZ6RGNMTjREZnpuaGF2NHd6MW96VHQ5YjBVL09YR0xDcDJwL29NRjc5R251?=
 =?utf-8?B?dmc0S1I3ZEtJK2p1YTJ2YTc4WDJaV21pQzNQMU9aUG1SbGJvRVZhaFlYUWIw?=
 =?utf-8?B?QmtRaVd6Tk5scmJWUDFTc2JDR0FJTHpEZDZ6eE54OSt0MjRaSmNGc0ZjQUFw?=
 =?utf-8?B?L25kY2FhekJNS3RiVFJEVm15MDZnQSthMFdxSjJ2NVNNaTJ2RTNKWnBDRUEz?=
 =?utf-8?B?SzQ1dDJHNU00QWNaVVdheUw0RVpuWDRVNEZxd0tiaE9kVWlOTy8vY1lzZFZQ?=
 =?utf-8?B?aXJZYzF4MVp0V0xvUHpCM2I1NW9aWldhWEdMakljRnhGSXZGcTdOVHhxTi9B?=
 =?utf-8?B?NmxYWGsyQkowbWZwMmpuNmc4YmYxaE5vZlFwTUpBVXZpaG50WlFlOWRzL0dT?=
 =?utf-8?B?Yk5vVk1oa0I2Vlp0MGpycUhnZ21UYmQyZGNhcmE1WE1EVXc9PQ==?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 4747589a-8ed4-485a-71c7-08df57abff32
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:27:14.4202
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB11137

> virtcons_freeze() tears down all virtqueues via remove_vqs(), which
> deletes the virtqueues and frees portdev->in_vqs and portdev->out_vqs,
> but leaves port->in_vq, port->out_vq, portdev->c_ivq, portdev->c_ovq,
> portdev->in_vqs, and portdev->out_vqs dangling.
>
> If resume/thaw fails -- either in virtcons_restore() when init_vqs()
> fails, or earlier before virtcons_restore() is called -- the device
> remains bound with pm_freezing still set and no virtqueues. Subsequent
> virtcons_freeze() or virtcons_remove() calls then dereference the freed
> virtqueues, double-free in_vqs/out_vqs, or call del_vqs() again. After
> tasks thaw, char-device file operations and HVC get_chars() can also reac=
h
> the stale queue pointers.
>
> Reuse the existing pm_freezing state to skip repeated teardown in
> virtcons_freeze() and remove_vqs() in virtcons_remove(). Clear the
> cached queue pointers under their respective locks in remove_vqs() (and
> on init_vqs() failure), guard the low-level queue accessors
> (get_inbuf(), reclaim_consumed_buffers(), __send_control_msg()), use
> portdev->vdev instead of port->out_vq->vdev in port_fops_splice_write(),
> and drop the stale BUG_ON(!port->in_vq) in get_chars().
>
> Fixes: 2b8f41d84699 ("virtio: console: Add freeze and restore handlers to=
 support S4")
> Signed-off-by: Jia Jia <physicalmtea@gmail.com>

This patch is still quite intrusive, but I couldn't find a simpler way to h=
andle it.

I tried pm_freezing instead of the NULL checks, and it didn't make the patc=
h simpler.

virtio_blk (0739c2c6a015) and vsock (2a24ba1694f1) had the same kind of bug=
. I just sent a fix for virtio_net as well:
https://lore.kernel.org/all/OS3PR01MB102512C2F298436B17F7BBEEDE7532@OS3PR01=
MB10251.jpnprd01.prod.outlook.com/

Each driver has to find these paths by hand. The core doesn't say what stat=
e a driver is in after a failed restore, or what remove() can assume.

Stefano suggested a core helper back then:
https://lore.kernel.org/all/auSZtMqcTz3r1nRk@sgarzare-redhat/

Maybe it's worth sorting this out in the core? It can be separate from this=
 fix.

> ---
> Link to v1: https://lore.kernel.org/r/20260416233753.134082-1-physicalmte=
a@gmail.com
>
> Reproduction note:
> The issue was originally observed intermittently during hibernation, but =
I
> have not been able to reproduce it again through the normal runtime path.=
 The
> current reproduction uses fault injection to force init_vqs() to fail. Th=
is
> should therefore be treated as directed validation of the failure path, n=
ot
> as a natural runtime reproduction.
>
> Changes in v2:
> - Rebase onto linux-next, where pm_freezing already guards put_chars()
>   and __send_to_port().
> - Reuse pm_freezing to short-circuit repeated virtcons_freeze() and skip
>   remove_vqs() in virtcons_remove(), avoiding scattered per-vq checks in
>   virtcons_freeze() and preventing duplicate del_vqs() calls.
> - Drop unnecessary/policy hunks (port_fops_open(), wait_port_writable(),
>   fill_readbuf(), control_work_handler()).
> - Clear and rebind queue pointers under their respective locks
>   (inbuf_lock, outvq_lock, c_ovq_lock) and read portdev->c_ovq inside
>   c_ovq_lock.
> - Use port->portdev->vdev in port_fops_splice_write() instead of
>   dereferencing port->out_vq->vdev.
> - Drop BUG_ON(!port->in_vq) in get_chars() so it returns 0 via
>   fill_readbuf() instead of hanging up the HVC tty with -EPIPE.
>
>  drivers/char/virtio_console.c | 50 +++++++++++++++++++++++++++++++++++--=
------
>  1 file changed, 41 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.=
c
> index 019bcae81af5..7b3974f7df26 100644
> --- a/drivers/char/virtio_console.c
> +++ b/drivers/char/virtio_console.c
> @@ -477,6 +477,8 @@ static struct port_buffer *get_inbuf(struct port *por=
t)
>=20
>  	if (port->inbuf)
>  		return port->inbuf;
> +	if (!port->in_vq)
> +		return NULL;
>=20
>  	buf =3D virtqueue_get_buf(port->in_vq, &len);
>  	if (buf) {
> @@ -559,9 +561,12 @@ static ssize_t __send_control_msg(struct ports_devic=
e *portdev, u32 port_id,
>  	if (!use_multiport(portdev))
>  		return 0;
>=20
> -	vq =3D portdev->c_ovq;
> -
>  	spin_lock(&portdev->c_ovq_lock);
> +	vq =3D portdev->c_ovq;
> +	if (!vq) {
> +		spin_unlock(&portdev->c_ovq_lock);
> +		return -ENODEV;
> +	}
>=20
>  	portdev->cpkt.id =3D cpu_to_virtio32(portdev->vdev, port_id);
>  	portdev->cpkt.event =3D cpu_to_virtio16(portdev->vdev, event);
> @@ -596,8 +601,8 @@ static void reclaim_consumed_buffers(struct port *por=
t)
>  	struct port_buffer *buf;
>  	unsigned int len;
>=20
> -	if (!port->portdev) {
> -		/* Device has been unplugged.  vqs are already gone. */
> +	if (!port->portdev || !port->out_vq) {
> +		/* Device has been unplugged or vqs are already gone. */
>  		return;
>  	}
>  	while ((buf =3D virtqueue_get_buf(port->out_vq, &len))) {
> @@ -935,6 +940,7 @@ static ssize_t port_fops_splice_write(struct pipe_ino=
de_info *pipe,
>  				      size_t len, unsigned int flags)
>  {
>  	struct port *port =3D filp->private_data;
> +	struct ports_device *portdev =3D READ_ONCE(port->portdev);
>  	struct sg_list sgl;
>  	ssize_t ret;
>  	struct port_buffer *buf;
> @@ -952,7 +958,9 @@ static ssize_t port_fops_splice_write(struct pipe_ino=
de_info *pipe,
>  	 * regular pages to dma pages. And alloc_buf and free_buf must
>  	 * support allocating and freeing such a list of dma-buffers.
>  	 */
> -	if (is_rproc_serial(port->out_vq->vdev))
> +	if (!portdev)
> +		return -ENODEV;
> +	if (is_rproc_serial(portdev->vdev))
>  		return -EINVAL;
>=20
>  	pipe_lock(pipe);
> @@ -1203,9 +1211,6 @@ static ssize_t get_chars(u32 vtermno, u8 *buf, size=
_t count)
>  	if (!port)
>  		return -EPIPE;
>=20
> -	/* If we don't have an input queue yet, we can't get input. */
> -	BUG_ON(!port->in_vq);
> -
>  	return fill_readbuf(port, (__force u8 __user *)buf, count, false);
>  }
>=20
> @@ -1950,7 +1955,9 @@ static int init_vqs(struct ports_device *portdev)
>=20
>  free:
>  	kfree(portdev->out_vqs);
> +	portdev->out_vqs =3D NULL;
>  	kfree(portdev->in_vqs);
> +	portdev->in_vqs =3D NULL;
>  	kfree(vqs_info);
>  	kfree(vqs);
>=20
> @@ -1964,8 +1971,21 @@ static const struct file_operations portdev_fops =
=3D {
>  static void remove_vqs(struct ports_device *portdev)
>  {
>  	struct virtqueue *vq;
> +	struct port *port;
>  	bool multiport =3D use_multiport(portdev);
>=20
> +	spin_lock_irq(&portdev->ports_lock);
> +	list_for_each_entry(port, &portdev->ports, list) {
> +		spin_lock(&port->inbuf_lock);
> +		port->in_vq =3D NULL;
> +		spin_unlock(&port->inbuf_lock);
> +
> +		spin_lock(&port->outvq_lock);
> +		port->out_vq =3D NULL;
> +		spin_unlock(&port->outvq_lock);
> +	}
> +	spin_unlock_irq(&portdev->ports_lock);
> +
>  	virtio_device_for_each_vq(portdev->vdev, vq) {
>  		struct port_buffer *buf;
>  		unsigned int len;
> @@ -1980,6 +2000,7 @@ static void remove_vqs(struct ports_device *portdev=
)
>  				;
>  			while (virtqueue_detach_unused_buf(vq))
>  				;
> +			portdev->c_ovq =3D NULL;
>  			spin_unlock(&portdev->c_ovq_lock);
>  		} else {
>  			flush_bufs(vq, true);
> @@ -1988,9 +2009,12 @@ static void remove_vqs(struct ports_device *portde=
v)
>  		}
>  		cond_resched();
>  	}
> +	portdev->c_ivq =3D NULL;
>  	portdev->vdev->config->del_vqs(portdev->vdev);
>  	kfree(portdev->in_vqs);
> +	portdev->in_vqs =3D NULL;
>  	kfree(portdev->out_vqs);
> +	portdev->out_vqs =3D NULL;
>  }
>=20
>  static void virtcons_remove(struct virtio_device *vdev)
> @@ -2032,7 +2056,8 @@ static void virtcons_remove(struct virtio_device *v=
dev)
>  	 * have to just stop using the port, as the vqs are going
>  	 * away.
>  	 */
> -	remove_vqs(portdev);
> +	if (!portdev->pm_freezing)
> +		remove_vqs(portdev);
>  	kfree(portdev);
>  }
>=20
> @@ -2191,6 +2216,8 @@ static int virtcons_freeze(struct virtio_device *vd=
ev)
>  	unsigned long flags;
>=20
>  	portdev =3D vdev->priv;
> +	if (portdev->pm_freezing)
> +		return 0;
>=20
>  	/*
>  	 * Block TX paths (put_chars, __send_to_port) before resetting the
> @@ -2255,8 +2282,13 @@ static int virtcons_restore(struct virtio_device *=
vdev)
>  	virtio_device_ready(portdev->vdev);
>=20
>  	list_for_each_entry(port, &portdev->ports, list) {
> +		spin_lock_irq(&port->inbuf_lock);
>  		port->in_vq =3D portdev->in_vqs[port->id];
> +		spin_unlock_irq(&port->inbuf_lock);
> +
> +		spin_lock_irq(&port->outvq_lock);
>  		port->out_vq =3D portdev->out_vqs[port->id];
> +		spin_unlock_irq(&port->outvq_lock);
>=20
>  		fill_queue(port->in_vq, &port->inbuf_lock);
>=20
> --
> 2.34.1
>
