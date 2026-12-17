Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797488725;
	b=gkWTQO8gu4LW3MgGgDLlSdJY4X/irdmWSJ+I2xLF9yR0Oo1jl+FMX1aYVVl4ACaonT2o
	 1lf+cia1w1KgFr4o1FYj78E0ZEHspByvy39mTeeSXiWXwPrSKnZeXNsLv0YYRc0x0x+6e
	 Jcsl7uOrqVYjI3+lt8kYaQm5p67VO2+TVcWPckWTmLfsTvrF9pKOnFnNW1PyARGQy+S+k
	 x+fMmpS46Zy0DWLLTosIAGeevrgSoP/ueGr0EgGoy/Qdy8X1PrEwpfFOA7jD3Nx9Nz4zq
	 JJwcQMwbfPnBYb90u4g5ucXI9IqT5n6+SOb4LbY7Mmt0MLJSrcbWMuMGhBwa80n3l8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488725;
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
	bh=Q3zFYveqzqETekgOiPuMHc1XooSOxDc60Mv3a0/jnKA=;
	b=T/QPU8GQhtOKatJlkN4Tj/R4gMoRamai+/SgafHNe6W6mL25cnomq1x2EmxU6HlaSFhb
	 kiGsSL9I1UWQx6YmEzAPOqfkc6nc8CWz6lf3Zeqp0JIZE6J18LdG1lNRk161e4L6rsZHw
	 KQEFdYbqP4zUH2T0R4rbOQyC6bJqhbf5E9VADcxtxnhxn42g2bLZRARr8eDeELwmP6D9B
	 byc/wIiZdlLVFGsf2RyOgDxU6eu/1KOFPo2l9stO0gbWeSlAnqC/X3jamTr8TGoN/jy78
	 lGBJYxGwHJRcUsrLppbkT+VrzXi1omR61QH7DzHGDxy14WQqtfATcw7ToGzyFlcbnCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=rlK4qyeK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.31
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011031.outbound.protection.outlook.com [52.103.43.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AC8606A32C;
	Thu, 17 Dec 2026 06:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87AC8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=rlK4qyeK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j/3XBMk8P/phEULcRu1zlocQitoo2eW241ewCp0IzQLscBlCe0I7pqEMx1KBJXcelnjMHxfQ6GM+4GYD08/r/IH3zHkrRT+RegxHEK10qQRntpobmqeX8uaFcqnSIqhSshgrSB5QsTc5qroN9OnwEXtbR4dU5gc1Px1Fg26/legekcUymi2BS8/clk42WrWBKbNj2dtCxsVDf9PL5/G4SHMVEF+8AVLOPckmxmo8hMA7r60FultRQagIXxbkFmYikHsLUEPQ7+l6jNJgjf5swa1WkjXVYBFRRiXmKBGh6jwtxq/OyJbZsfEDj29V1s1d+Vu8PESQOmlpbNwHrJ8VrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q3zFYveqzqETekgOiPuMHc1XooSOxDc60Mv3a0/jnKA=;
 b=aaRs4GGSWjr7cZs4ZeSLvxXq2kojhmxQOII6H2wjdCOA7j75PrjTFEijwL7GnMXasDvMMSHB9tONL8pycnrTYsMM8J+qJd58mKvUGT+Ubtfzm8wmcrccfSHOh5vljVvshO704vhnh0xjxqKwU3fTTXDtua5avwiFytctPBKuZ55qdm+KQyQx3h8uhzgxD81DK71xqTQwiC9VE6sAN2cGguaKqk5OQENozk99Yk6mfEdvQoS3K+mQue36MaVjiucCWVW3/NyYyMM6i1UttgkHWa4npDIXmbZc2ZX7J4vKuZvrgIM8EzHUE8A+0iaOn2tvJk86J5Ns1e6V7GEhWenJLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q3zFYveqzqETekgOiPuMHc1XooSOxDc60Mv3a0/jnKA=;
 b=rlK4qyeK1KZ9EbjDQnEYpHCtF5y8AI983wkEmqJ7xgKasBzzRHk8urD2i2y9byvG2aqLuMhX1rvhir5HVcEIlAiFw3LcccNhUBj/TNDaCxgCoZzAqwiVda+K+1ZIDZeecXz4jM2mkeJArRZbFVWg1uP4DmakAleRjp0GguOiiqQTw32/FKs1PKNASVRwiI7SQh4Pix9R0R40gclKqtn0nZDvXSSV9Wu0BY4SaqJrneLZBiWktu+scIecq2mTNI2JTlxCKMe0JPIYlND+KtNbTaStJHCtMR562qgRFLOABha4JjZFCN8FOGCiOb0ygKSZ7pLU1e5UPqd5HlipKOq7Zw==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TYWPR01MB11932.jpnprd01.prod.outlook.com (2603:1096:400:3fa::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 06:25:18 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 06:25:18 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH]_virtiofs:_don't_allocate_with_=5F=5FGF?=
	=?us-ascii?Q?P=5FNOFAIL_when_reclaim_sends_a_FORGET?=
Message-ID:
 <OS3PR01MB10251BE5282C15DAB7DB74745E75D2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <chris@chrisdown.name>
Cc: <fan.jiaming@hotmail.com>, <miklos@szeredi.hu>, 
	<gmaglione@redhat.com>, <vgoyal@redhat.com>, 
	<stefanha@redhat.com>, <eperezma@redhat.com>, 
	<fuse-devel@lists.linux.dev>, <virtualization@lists.linux.dev>, 
	<linux-fsdevel@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<liwang@kylinos.cn>, <kernel-team@meta.com>
In-Reply-To: <ayLhBzc-b5uZvNlj@chrisdown.name>
References: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
	<OS3PR01MB10251C872AA0E03BEE6F52BD2E75E2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
	<ayLhBzc-b5uZvNlj@chrisdown.name>
Date: Thu, 17 Dec 2026 06:25:13 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TPYP295CA0050.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:8::12) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <6b174961-c62c-4e0a-b7ac-19a7dbf71aaf@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TYWPR01MB11932:EE_
X-MS-Office365-Filtering-Correlation-Id: 873d95f2-e9ac-4335-14f7-08df5c0684ea
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|55001999006|24021099003|51005399006|25010399006|8060799015|19110799012|6090799003|5072599009|22091999003|23021999003|15080799012|25031999004|24121999003|40105399003|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?R2FFUU1LRmxJRnFyZ0d5VW5iWEVpMm44a3BLLzF1YktFanlHU0o4SWVoaDFT?=
 =?utf-8?B?LytiMzhFR0pnZFE4OEhjeDZrMjRxZGRYV004SmRHWmo5OTRRZDJwdjUwK2ti?=
 =?utf-8?B?OWpIa1RjTzFqaG1UV1Iwa0RFSktvWTBoOUE2dDhpMTBySW1kVzR4d0k1R1hY?=
 =?utf-8?B?a2Ntd2dJQ2hVOWFEamhxbElzVW5lMmlSYzhkS0toU2cvUFlVU01pV2ZKa2Za?=
 =?utf-8?B?L2NJTzU1RkJ2dWFFRnBmSW5ZRFRTWE5wQ083VWxHa045L09EbFNtRWRzT0lK?=
 =?utf-8?B?NVQyMVBQdWxmWVc1OUQ5UUtJZFJnK2ZoRW5HQWRqaEVRaWxrcXNybCtLSk5F?=
 =?utf-8?B?d0hBRmtjcE1KTG1MRGUrQVljcmRKWjF0R29HZjBad3B0Q0J6dlI3VDdRNVJI?=
 =?utf-8?B?ZEJYNHd5aHhYMjl6WnpsSU9IZDhRTVBDSTJuR3FiY2xRam1RVGZLd243Qy9r?=
 =?utf-8?B?MHFCcVJaUzlDNzdHMCttVURvVk5xWCt0aWVWQlVNQk9KNHVLMTFMdkJNcDF4?=
 =?utf-8?B?c3ZVbzBvTUNjbndmbXV6bDJURkxSSWJjNTFWOXA5UVdzbkd6LzZ6QTdONjRJ?=
 =?utf-8?B?NHEzaUE3Yjh1eVJ0T3FLajJqeFVILzdTNzZNTVdCRkc2bnFYQlB3cXlxeFY3?=
 =?utf-8?B?SjRCRWtPUUxEZW4zRXJFZTVVS25wdFZvSjBoNzBLc3JiZEtrMmpLYzMrdG5G?=
 =?utf-8?B?eFpvdHdQVGNMeGlKTUhCdng5YXNSVkV1QnFpZnBtL1VxS3A3a0FWN3B5SGdB?=
 =?utf-8?B?Uko0QXBoZ0RaaVg1SzJaVVZpYUF5V0hqaTJacTNSc0Z1N1MvNGdwd1FTNGVH?=
 =?utf-8?B?UlZtZnovQlhpc09nZXBYalk5aUZUN3lDanNTOHpSa1h1bUQyblloQUJYMnpy?=
 =?utf-8?B?VVFVbDQ3QThPM3BjS2VaNUM2a0toWmdDYm9TbG1qZzBOSzB6cStQRU16WGFy?=
 =?utf-8?B?Z05sUTlWZzJIT3pUbldzb0s4K2JENmNwYWt0UjZpRk41YWFXSXpZMzVrZXZM?=
 =?utf-8?B?UHJzZ1U4djJHVjh0ZGoxd2hGT3FSaENrem5DR2tBQVBwM3hQR2pla0I3Q2dG?=
 =?utf-8?B?ckJkZE81RWkzazNVdXkxU01JN09YZVdoVHI0L0k2T1dYc29qK3lNZDU2bU9V?=
 =?utf-8?B?YkxqLzlFVlNSOXgyc3o1Wlc2SEFpazA1RnZyZkNxZnRZU0Q4alZiV0kwczVr?=
 =?utf-8?B?V09DamJqelpvVHRsbWZGRWc3VXFoWmxJSWdVVEJVZnJCVmFNaHQ3NklYWkkr?=
 =?utf-8?B?WFhEUUlXcFQzVEdNNnlnNjZZaFFraVJraU5La1VIV1lKRDIzOEVmTU9RTlVv?=
 =?utf-8?B?a3ppUlRqUVl5Z2JSZjdqMVNqK1NBSld0VS95UEFJajJObVM1VENkUDkrOTUx?=
 =?utf-8?B?UnlPVU81TjNUSjVEVkFINXFFM3ZzcEJITmQydXhsQS9COUduUzlCK3psclFM?=
 =?utf-8?B?d2libVhrWE1Cb0g1N0ZHQTNxZFBHb2o3dTFlb1JVMUJQQndvTWFkUzZNb1A2?=
 =?utf-8?Q?NFdAFxC3c5HV6SCJKmXeDyJt8w6?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d1FBbUZtYWR4NVN2RTdkV1ArUVN4QUZpblBNeEZIdkxYOUpQRHlnZUhBaWlr?=
 =?utf-8?B?YmE5WVNFU2p6SDdNaVNDYmp5ZXBHOVgyc0QrV2k4QStJd1dzN2ZUZ2lHMEsx?=
 =?utf-8?B?dnA2RzlIL0hTSEQrMy94TDMzbVFnL3lqc1l3SDVnUEhCZlIveXIvYklLK1h3?=
 =?utf-8?B?ckkzRThERFR4WUFZVndNMExsNGZBaDBmMDBLeUJJcHZSV3NnSVJtNHpOWWps?=
 =?utf-8?B?QUJKVVdUN3FwNFNqUWM1aDQ3YzVxek9JMGVqTXRDZms5R0lWdmhZY3pBVXl1?=
 =?utf-8?B?c3JURUZUNWdVaTkrYzRrLzJVWVlTd3pqSVBoQ3poUmMyeXN1MFVGeFBqUlpn?=
 =?utf-8?B?cGl2WjRXMloyMitKRitnR2tzb1U1TTQ3MFlBUW9VMXp2Sy9UMDhnYllTeTBV?=
 =?utf-8?B?RWtTNjJOZXBsazY4UmRLYi9DTCtOQnBNZ3VyL1NGQkN0clJxcFZWWGJDVnRp?=
 =?utf-8?B?K3FIUVhXclllZ2tBOVlBNVpVRWszMVJFS3l1RllaVHJEYVVUSitOZ3liWnVr?=
 =?utf-8?B?RXl4dE00elJWbG9DaktrVzFYcUJaQ1h5ZHdzZXJ0UFJOZTVWd3NBYmRieDVv?=
 =?utf-8?B?elR6U0c0MUJUdTdCbWtGb1BkbVpGOFZNOUswd3VXeko0WHNIbFlaV3djaVY4?=
 =?utf-8?B?dzdIUVFtUTZlNjNEK21UVFlncjRqd3dJOE1ac3FOUG5mbkNUVFNzMCtIRjRX?=
 =?utf-8?B?Q1orZlZ3K2RGblBTSUZBeUlXcmE3RE1JVjlBTk9TaExJWkZFcWhuK3Q3NGxT?=
 =?utf-8?B?TmFEYTVaNENuMnB6SkRrcjM1bVlRN0ZSRDhDQVNlTUZRNU1vSzZtQ0k3Witu?=
 =?utf-8?B?WFA3dnJZbEVPZ0hlK1hoeHp0d3k4U1ZlN2xQd2tyVjlRVmJRSlpacDNvTVpG?=
 =?utf-8?B?Y3NMc3lScTBPRldwUVpsckdnSStRaDdMK3dCbTJnOGQ2QkxMMDV1SkpSYURv?=
 =?utf-8?B?WGxxSkYvZWRXUTZCdDV1RkpDcmxsSWU1ODJRemNBTzJYN2M3Q0w4dWNuTm1O?=
 =?utf-8?B?K1JYcWUvQ3lkYWVJL1hqZFVMbkJHNkR2Um93NUwwUTErbCtmYk5SYVR5K0Fo?=
 =?utf-8?B?dTEyVE5zdzh4OVdHR1YrR3RqUnhnR1U2UEFCdk5IbUp0QUMwUCtEZWlHNktP?=
 =?utf-8?B?WmgyNVplOExhTTlLSEhrWlBVb0dPZGFYRjdNUnVPR3YwSzdnYXRHNlIvRlpD?=
 =?utf-8?B?b0dqV05tdWJPenNWdkpFd3N4aE9NODRYQ29RWUJmMmdoenR3TTEyVWdVcTAw?=
 =?utf-8?B?VmtibHhKSU9aZVp2N3NEVVNrZzVOYTdob3QvaFFoTE1VYjR0S2tIWTRSck40?=
 =?utf-8?B?OUpPYVZ0aUo5ZFRMNnFLN2ljZ21SZCtjZ21SRHZlQyttNnJEK2g3N3pOb1hh?=
 =?utf-8?B?QURab1RGK0VlcTVxcjFHTXFMTFlPUGxJRzQzRzBEVUhVMHIwL2FnNEdENHJ4?=
 =?utf-8?B?VVVxRXRPQlhoZ0pqcXcxWDdnTStEcWJKUVFPS3ZEOE55a3F6ZHRrNy8rMCtG?=
 =?utf-8?B?b3h5MVAyTDRHQW45c1l6YUxwOHJpRU5kUmNWdDcvRFlndi9VZkdMNk1tSEFo?=
 =?utf-8?B?b3NIQVJmVVd2VTFpL2JUWVk2NzBsY3IrVkhhQUZ4SVozbCtkaDJYQXdxK01F?=
 =?utf-8?B?eThOWmVVcEpBVmw4UWpJMVBidmlWblhjQ2VXbDFYU1FCZUs1dHFxamFHei9j?=
 =?utf-8?B?Nk1iMytKMUt1WW5IcVBQMEI5MkowR0p6S3lDZmkzTzhRQWRSUm54RGRMdEto?=
 =?utf-8?B?Q1J5dVRHeUxSVk5XL3Q5Ui9nUDY1L2tXVUdISDU0dFhjNmNGeVl1R2xNVWZM?=
 =?utf-8?B?VkJXNkJ0RXE1bVdVcWhzRWMwQ3BDYmx3WVNQNk1JdG5ueVlITlZ5YmVMNi9r?=
 =?utf-8?Q?AWNnDlkHbz9/B?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 873d95f2-e9ac-4335-14f7-08df5c0684ea
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:25:18.2938
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB11932

> Hi Jiaming,
>
> Thanks for the review!
>
> Jiaming Fan writes:
> >> Let's allocate the request without __GFP_NOFAIL, and if that fails, ha=
nd
> >> the link to the hiprio dispatch worker.
> >So if there is a worker, why not defer all FORGET requests to the worker=
 instead of maintaining two paths?
>
> Fair enough, I did this in this patch to make it easier for stable. I als=
o
> wanted it to leave the case that works today alone rather than poking the
> bear, but yes, that may be reasonable :-)
>
> The allocation only fails once memory has really run out, so in practice
> FORGETs still go out straight from the caller as they do now. The worker
> only sees the ones where the old code would have looped in the allocator.
>
> This also is what virtio_fs_send_req() has done on -ENOMEM since
> bf1dd4fbe5b9 ("virtiofs: retry request submission from the worker on
> -ENOMEM").
>
> That said, sending every FORGET from the worker would keep the allocation
> out of eviction altogether, and there would be no fallback that only runs
> once memory is gone (which is hard to test). So if you'd still prefer tha=
t,
> I'll switch to it for v2, just let me know.
How about splitting this into two patches?

Keep the minimal fix for stable backports, and then unify the two paths in =
a follow-up patch.

A single path would be easier to test and maintain, and would avoid the ris=
k of the two paths diverging over time.
> Thanks!
>
> Chris
>
