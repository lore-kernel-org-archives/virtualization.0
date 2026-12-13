Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797143607;
	b=JIwH/cgw2FUG8gvtRLN7LuGjzFThPuIlUTxdMut9tblS91zd2ZG8RJbnBP5a9jV4lJkd
	 lWBv2f5CtQhXT4013wXBfCAr9UaG/AIQrzjo6A+BZV6vK150Ko2r8xugqeAN3PwCn4mg1
	 j9XapzCHh7ox3eiL+ie6UKs/ssu85oT55cHZueOwKo/paI6laWmuYCg/k8cjBkFReoCyH
	 xqc/jrVEQmzS6O+UwaYWrgB12kgGLMd3wVXyKQ9XtaRjZTjOz4/maeP0z9fS4okX9rHVW
	 0XO4pwxSKDYe9y4dqGmU5mVD01azPMn/hWaAjt1vCUYg+Vd5t3SrJG7jQFWk9J6IcjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143607;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:Date:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=sG/pnMADD/EGqe/cVXHX2n9Un/as4WM3uAAAo61j8a0=;
	b=kKNH/ev0MyZ82Yly1HyVLDtglHCceRShE77UFbm/INgsRaG2WK2W8xS1grTBarVK8nZ2
	 s/zubYpfxdVOZWAErt/+w+djc7DEVM3i47JDCh0/eFwnaDFexIticejbx4MhvuIA5BIKy
	 FbELnZUS2jpNTOhy5d9FMpXoqc+KLVOi0rnOAVasj66TqCkyvBvISirSkggXTMDPTO/dD
	 2J8Oqoz/ByebT1ZEpC4ywQAtdXwDaB4Jy2P329nVFQ3WDicDXeMiWZY7oMq/brta3MFmW
	 9agnAPOQP3fcKdys5BGQjXKojNph/9az7FptA5fMjmvTsPbIY+wdLvMeWquSH/th9lA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=PP44LY6i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.29
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011029.outbound.protection.outlook.com [52.103.66.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FA5606A330
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 06:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27FA5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=PP44LY6i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AOfR0H+BuydPit3s6pQUX2R3LM9LCV6gvZCelEiF0N9dd1dHHaIOLJNYo2E8FsyDX/UvnWRtwh2kRHfXcv2L/Ppj7uoB9ETLpHLq1sjQ2d0x01UQ554g802OoKFxStJh7RI0wLkQVnLryCef583rtY9hRHlkpvPb+9QmxwoMMKL9avKH1iW7rqDQ1ZgeG6hb4E9pqxYtRKV6cCxstf3ZtS/X+/tH+6EF+cF7Ze2o8ZMmmS0PnZ6ecjQ7HZIrT00/ZXLtZMTYzLSstTOs0g1gr4rQ/8AdpWm47LzuV/onah4jRujeJ9cjCF1w10S/z+MnabqevOkQSzrsTNk9rS/dTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sG/pnMADD/EGqe/cVXHX2n9Un/as4WM3uAAAo61j8a0=;
 b=OvRVbyuX/FXIXzw/AdnrhzFgbeFdg4icQWuPU9YqQ6C6qSkFwbUYYLLYHTiJvmxOaIduaTqfupyO+yqiYuz19H5Q6qRdTjRGrQjgDVvUQdW2+3A4iuwCh9uRH9Zb/Tp5K3eKM1amRifNafd85zvf1MT8957biG+iEk3MD5Czg7QC2HvkRb5xu5tFAmxuuOySxDlrF+3ygJ9w14QJvDL8qJrNl7scPliXDLTQ6ltL3eWuJQUH5lW46pa/oGixUYxhseoiW6Jl4HyAJG/EHMKHctVtMvlS7S/5tyZ+xrgfeEde2U5O3XYDxvVyPHyUr0Dv+PRYwoT3CrmXsy2T7cn34g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sG/pnMADD/EGqe/cVXHX2n9Un/as4WM3uAAAo61j8a0=;
 b=PP44LY6irvujy6DhYR0BnGhfLwjpeF9g5J0CBvRDAfzrjYy1zRYCaG7W0f2r3h1wmQXSYpvutZe/Ns13OjAhX3i3aZiJLo0M93ap/1GG5UlqX+4vDcXCXIN7U/Bu/we/qEJY8bgBDLiTij3kXcYg+JE5HNTyUMvGG+tuhVhY1zTJjTo4AVx8jdxREjgf1pxNOz+Ktg5Jxl+5VC9ZxaNgyreOKNC2FfEi8HUroGOZWgTzK93LUEGa8mEclPR9reue/mfTCbjbPlmP7RBHj6+24wNszoHn4CUAYWr0T+VNo+3RkkQR1ZzIScETF3XvdMYyrSm9p3OOejz+Q5OjHQbO5Q==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TY1PR01MB10739.jpnprd01.prod.outlook.com (2603:1096:400:323::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Sun, 13 Dec
 2026 06:33:21 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0709.005; Sun, 13 Dec 2026
 06:33:21 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?[PATCH_net_v2]_virtio=5Fnet:_fix_teardown_and_queu?=
	=?us-ascii?Q?e_access_after_a_failed_restore?=
Message-ID:
 <OS3PR01MB10251117FA7F17F9A35C844D4E7512@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
	"Jason Wang" <jasowangio@gmail.com>
Cc: "Xuan Zhuo" <xuanzhuo@linux.alibaba.com>, 
	"=?utf-8?Q?Eugenio_P=C3=A9rez?=" <eperezma@redhat.com>, 
	"Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>, 
	<netdev@vger.kernel.org>, <virtualization@lists.linux.dev>
Date: Sun, 13 Dec 2026 06:33:16 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TPYP295CA0008.TWNP295.PROD.OUTLOOK.COM (2603:1096:7d0:9::9)
 To OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <7841fd89-eed3-456b-bcc5-ce9a9e1a2123@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TY1PR01MB10739:EE_
X-MS-Office365-Filtering-Correlation-Id: aebb5482-4858-4e62-b52f-08df58e2fb0e
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|6090799003|12121999013|22091999003|25031999004|24121999003|5062599005|5072599009|15080799012|23021999003|51005399006|25010399006|55001999006|24021099003|19110799012|8060799015|440099028|4302099013|3412199025|1602099012|12091999003|40105399003|10035399007;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?YkFRRjh1WVpNTkJMWnNKTmdQcjRVeDhYbklSckZSM1ZHcDY0clNaSWxIeU1M?=
 =?utf-8?B?Z1hkanRlaGZnbTYrM25DaEZNZVFVZ3BHdndKYmlrclJtRTk2MStOUURUVllM?=
 =?utf-8?B?bUh5RUNhaTVSdFFJY2QreVRybGZDZVFIRlNpVjZEZUlTanJsdnV4bW51QjhE?=
 =?utf-8?B?Y2V6VndVaDNUaFByL2ZaSXhRRnF6QnBVT1ZCOXZmMm1MSnlzUjZiU0x0MjE4?=
 =?utf-8?B?M2ZDR092UFozY25xdTMzR1NMeG80UlBkcnNrRk9lK0ZVekJ5NGFRb2VVS1hG?=
 =?utf-8?B?UUU4Wm4rNjlWOTB4dVB4emZ6VEtaMVcxdytEdnlnRVVOQTFVMXVqYjZNdW1y?=
 =?utf-8?B?WnlrQVRMN2NVVEVERHhYTmdpK0pTc1B5aDVSUnp6OWpPUHdKNWFqS2NCU1Jw?=
 =?utf-8?B?NFpHbHRMUDdRd0x5Y2JUVXM5RFRMalhKdU5sZ2ZRTlFXcVMxZ09QdStpT1hs?=
 =?utf-8?B?VFlpb1l0L0RHWEh2MUVzQi9jMjV6UlZGSHYrVDlzZGF6am8wYS9BblFRWWJp?=
 =?utf-8?B?NjQ1QlU5aE9kY3NRMEpITHExTWFuTzVySkpSUEJLOXo1MDZCTW0vckgvZzVC?=
 =?utf-8?B?NFU0V0ppRWdSdy9nMEJXNHZCdk03MWFFdi8rK1JheFNiSkIya3dHcmk3cEs3?=
 =?utf-8?B?aE5YQ1hndE1jV2dpdjh6VEZjRFoybXVqYm9XQTlydHAzdzQrYVFCM2hCdEIy?=
 =?utf-8?B?NURHeGgyUk1QWXJDRi9wTVROUmhMM2RPMzR1UGhOMGhrWlhRY1JqOWRFUm0w?=
 =?utf-8?B?WEdpQi96YjJkTzhtRkRYS1gvM3IxdnFPMmhTMGZhakV6RFh5aml0UTNqeVhH?=
 =?utf-8?B?MHRscFloR05vZTlGYi91bjBRYUlnQU4wd0tCWG5XSktGbUFKdWV2bEN6OEoy?=
 =?utf-8?B?aWhhcHIrdU9POUxNd1pGVzRsRk1WeFdSUjM2NnpaSk1kL1dtRTE2Q1BENi9w?=
 =?utf-8?B?UisxdHVwdDZMMUZ5TDYwMktCNGU5OElHazJNWEIxa0tWMDAvaE1jemVFb0FR?=
 =?utf-8?B?SVZCYUFtNEpUY1N4ME84YlFOR1FDeWJuVW8rbmovVFhiRUQrcEVvaDF0N21h?=
 =?utf-8?B?cnk4TlArVmFhRHdqdG9abDdMOUYvcHBGUmYzZHovenl1cmQ0VElyNFd3Mlg1?=
 =?utf-8?B?S3F6alprcEVBV1dSSUQrNDA1Zy9OMm9xbzZvTy9SWXBMdjNTTktacXNFdHVX?=
 =?utf-8?B?UnYrazVCNU1KY3VvRTJhOXAraTJYTUMrVUs2TlB2YmI0NmM1OGQ4dWJCaFhC?=
 =?utf-8?B?eEVSVE96TWhybWJhUDNmY25pY1ZvWitlaTVLcTYvTUQ4dFI0RG0vbDJIa212?=
 =?utf-8?B?NXVyazduT3Axc0ZtU0I0cENrM2ZoUVovZjA1U2lLYmFnQkx0d3BxS3lITG9m?=
 =?utf-8?B?UGlETy9ielhZQjZ0UCtUUWhQM0NKYyszemlFOEpUNlpVTjA2VXJUbVRWSnll?=
 =?utf-8?B?b1ovQmxFRGcyNVBUcmlaVzNlakVOMFl1ZWo5MjNuRy9Jc0NWb2NwRTFBaDBC?=
 =?utf-8?B?WjNWMFF0NXR0VDRrZTBBVlVJdlFTbHVkRHFlODFTRUowaTVia0lXajRpcW1F?=
 =?utf-8?B?K0R2ajJGbjhkV2xlbmdyUENBa2l2ZW5sK3VnL3lUWklHVmhJOVZ6TCtCZVR2?=
 =?utf-8?B?bzVVQ0p0ZFFZMEpuT0UwNVZZZHQ3QUtZdjBqRUNOUjF4YzU4QkxnODlyQ2xM?=
 =?utf-8?Q?JjMAIFVofM1olTRjz7nb?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cjhRdUFlK0dHcHNrMTNnMldvS2JyTERXVld1T01ZeEtiQk5PMGFyNXNXZkIw?=
 =?utf-8?B?U201Z0NIZ2lBdURuOXc5YUNDbnNXbG5zdk5qWldQSTNtaWF1Vk4yT2hiRkxq?=
 =?utf-8?B?OWwzd25IRGNZbTlGSnZ4SkVYU1JvWFpDRldBcFZaNUlXQ0dMNkpaV2JNZ3dB?=
 =?utf-8?B?YzFkdytHYi8wdldzd0RQRUJiMjFnRldRT1QreDJHU2Z2dzYzRldsQldCZUVB?=
 =?utf-8?B?R3Uyd0NLR2ozUGFVQmk2SGpPOWI2K2lYMDFhVjRwalJXVWZKZE1ONG9ISUFC?=
 =?utf-8?B?UDNvNHdUN3FMV2RqVWFFNXlYaEpzSVl2bW16VjhsRkVkUXhGMk5aUStrOGJa?=
 =?utf-8?B?MXl5dzlsYUlibktpL2NGRUdHeWFpaWdXUXBCMzhIdHlJUmxRZ1FTM0NxTnBW?=
 =?utf-8?B?UUJ3S2Z0MldLRHNwRDJ6ekZCbDg4eHRFYzdZN0FCNGhzUytjVm83Z1ByRTBl?=
 =?utf-8?B?eklRazQ2cnRRVy9pSFJhSXd0VEtZd3ZyT1hRd1RvRzVTczMxRENIakpNWWRJ?=
 =?utf-8?B?Rm9NNDVJdWJTUzBOODVyREtOaEVVY3RBQjluM2VUUjA2QmxEdThBYm1yR01L?=
 =?utf-8?B?RXJTUk9RamE2WjVqZ0FzZk94bklpN1g0T09xN0c3cFJQUTBxbkFVeEg0WVFM?=
 =?utf-8?B?ZDd6RCtON011TG9HNU9zNHpJRStPTThsWFJVZzZaaExaZm52bVJCOGVXNmk1?=
 =?utf-8?B?ci80eFZZNnZueDFoelJJNk1FSVhNLzV1aWVvOWd3Q2hVWkZyNWIxM1p3eGxv?=
 =?utf-8?B?b3BaeXdyb2tmeDBvMUEwK1NyRGJNeG8vQ1puVitQTFZVQTJwTUtrd1YxTkFq?=
 =?utf-8?B?bFB3enp2NGxCdnRncG1ZRUp5QnRYKzZSQnN4T3F1ZVNHQ0p3eUYxQ1FBYnpG?=
 =?utf-8?B?ZFlCWTVtQmJ0Z3FBREp4eEJMWXp6Wnp3emdYNDZuVCsxa3ZUMGV4S0ZYRE1X?=
 =?utf-8?B?V0hwbDloZ0IxcVlISXJPUDVnaW1qMDB2Q2FXTVI3b2dMa1hBOWVFVFhRdFlN?=
 =?utf-8?B?WkFidUFjTHdRek1ZZG80Yyt5ZFVhUTZDdDJPUURPRHEyV3R6RGMzOW4zdUlq?=
 =?utf-8?B?TitkMU1aWFVsWklPVTRWdzhGc296UE1tc2RvRUxOYm9GbUpnRGpNTVRsek84?=
 =?utf-8?B?Ung4NnpYRnQ4VUNMMmZsamZmdklMNEpPYU5MbkJESU9Cem4zSDFlUjVYUjJ3?=
 =?utf-8?B?TDBlb01ReUgwTFliSzBodjN3ZVU1S1YyeGFOQVFXenEyQjNaQzBKaGNjd3hT?=
 =?utf-8?B?YmRiQlcySUJjZTNCL2lrMEpOV1lLTVJzV3IySUIyTk9ZYXJxQjFrelBZYzhr?=
 =?utf-8?B?a09IOGUzNmJjcndid2N3emMwMWpyK2RZNmJIekIxQ2xpS0hqaUREYXcvZVNS?=
 =?utf-8?B?bkNnWjlzNW85M0xVakJGWmRxdWQzamVKQjJpZXZFVUM0NmVnM1FaVWhjMmhu?=
 =?utf-8?B?VjgzY21GZDM0ODlOcVZ5cVFFM3VjaDY0d1h3Wm55U0JOaGM0UHE5cUp1QlZO?=
 =?utf-8?B?V096dUEvWjJ0Q2lGcHQzKzlPOUVXQ0dxeEJpd0JaUEJBbk1iT3BsZk50RkdB?=
 =?utf-8?B?SzNwaXZBbEd1eGFnbU9ZWmNUdTZXc2JnTTBYVHhXV2RuMDJyTDQ0Mks5NFNJ?=
 =?utf-8?B?T21yck9WNFZ6SmJINmZyczM5TTd2QnZaTm5UZjV0VnJ0Wkx5SG1zT2FST3BJ?=
 =?utf-8?B?aEpGNS9DWGhDTm9iYTJLQVlNU1NwdU4xSHhrZUVYR2Rwc1U5cW10M2lnaktM?=
 =?utf-8?B?VGdjemNnYTFqU0JkNnh5M3VwWTFTU2lLdUJkaGFwd1llaVBOQ2VxeTRmY0w4?=
 =?utf-8?B?WFcrL3c2QnFGYVg5bklSS21EcDdUYWQzNC9kOGxNNFVUbUljdTRHazh2elN4?=
 =?utf-8?B?L0xuQkFRN0RvUzNZZytHM0N2Qi9YOUE0TWdpTzVYRUQ4TXc9PQ==?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: aebb5482-4858-4e62-b52f-08df58e2fb0e
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 06:33:21.1019
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY1PR01MB10739

If restore fails, the netdev stays registered, but freeze has already
freed the queue arrays and removed the CPU hotplug instances. Reading
/proc/net/dev then reads the freed rq/sq, and unbinding the driver
removes the hotplug instances again and oopses.

The netdev is only detached in virtnet_freeze_down(), so treat a
detached netdev as already torn down in freeze, remove and close.
remove still resets the device. Hold RTNL from the running check
through detach in freeze, and through attach in restore, so close
never sees a detached netdev after virtnet_open() has enabled NAPI.

If the netdev is brought down while detached, attach does not wake
the TX queues that detach stopped. With TX NAPI off, nothing wakes
them after a later open. Start them in restore when the netdev is
down.

Clear rq, sq and ctrl when freed, and check them in the callbacks a
detached netdev can still get. Refuse XDP TX and XSK wakeup while
detached, and read their queues only after the presence check.

Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to support =
S4")
Fixes: 8017c279196a ("net/virtio-net: Convert to hotplug state machine")
Cc: stable@vger.kernel.org
Signed-off-by: Jiaming Fan <fan.jiaming@hotmail.com>
---
v2:
- Take RTNL around close/detach and open/attach. Without it, a close
  between open and attach in restore could skip the teardown. (Sashiko)
- Start the TX queues on restore if the netdev is down. With
  napi_tx=3D0 they stayed stopped after fail, down, restore, up. Ping
  works now (2/2), v1 got 0/2. (Sashiko)
- Read the queues only after the presence check in XDP TX and XSK
  wakeup. (Sashiko)
- XDP detach while frozen still leaves stale XDP state. Same thing
  after a normal restore: the new rqs have no prog, so
  virtnet_xdp_set() returns early. Left for XDP across hibernation.

v1: https://lore.kernel.org/all/OS3PR01MB102512C2F298436B17F7BBEEDE7532@OS3=
PR01MB10251.jpnprd01.prod.outlook.com/

Found this while looking at the virtio_console fix for the same
failure:
https://lore.kernel.org/all/20261211042721.28865-1-physicalmtea@gmail.com/

Tested with failslab in a hibernation test cycle (pm_test=3Ddevices),
QEMU virtio-net-pci, KASAN. After a failed restore: stats reads, link
up/down, unbind, a second cycle. No warnings.

Not covered: readers racing with freeze, XDP/XSK across hibernation.

 drivers/net/virtio_net.c | 87 ++++++++++++++++++++++++++++++++--------
 1 file changed, 71 insertions(+), 16 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 1cd64f9e12e7..e1f2ddb4f110 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -1504,11 +1504,24 @@ static void xsk_wakeup(struct napi_struct *napi, st=
ruct virtqueue *vq)
 	local_bh_enable();
 }
=20
+static bool virtnet_present(struct net_device *dev)
+{
+	if (!netif_device_present(dev))
+		return false;
+
+	/* For lockless readers of the queues. Pairs with
+	 * netif_device_attach() in virtnet_restore_up(): the queues are
+	 * set up before the device is marked present.
+	 */
+	smp_rmb();
+	return true;
+}
+
 static int virtnet_xsk_wakeup(struct net_device *dev, u32 qid, u32 flag)
 {
 	struct virtnet_info *vi =3D netdev_priv(dev);
=20
-	if (!netif_running(dev))
+	if (!netif_running(dev) || !virtnet_present(dev))
 		return -ENETDOWN;
=20
 	if (qid >=3D vi->curr_queue_pairs)
@@ -1630,7 +1643,7 @@ static int virtnet_xdp_xmit(struct net_device *dev,
 {
 	struct virtnet_info *vi =3D netdev_priv(dev);
 	struct virtnet_sq_free_stats stats =3D {0};
-	struct receive_queue *rq =3D vi->rq;
+	struct receive_queue *rq;
 	struct bpf_prog *xdp_prog;
 	struct send_queue *sq;
 	int nxmit =3D 0;
@@ -1638,6 +1651,11 @@ static int virtnet_xdp_xmit(struct net_device *dev,
 	int ret;
 	int i;
=20
+	if (!virtnet_present(dev))
+		return -ENXIO;
+
+	rq =3D vi->rq;
+
 	/* Only allow ndo_xdp_xmit if XDP is loaded on dev, as this
 	 * indicate XDP resources have been successfully allocated.
 	 */
@@ -3616,6 +3634,9 @@ static bool virtnet_send_command_reply(struct virtnet=
_info *vi, u8 class, u8 cmd
 	/* Caller should know better */
 	BUG_ON(!virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_VQ));
=20
+	if (!vi->ctrl)
+		return false;
+
 	mutex_lock(&vi->cvq_lock);
 	vi->ctrl->status =3D ~0;
 	vi->ctrl->hdr.class =3D class;
@@ -3721,7 +3742,7 @@ static void virtnet_stats(struct net_device *dev,
 	unsigned int start;
 	int i;
=20
-	for (i =3D 0; i < vi->max_queue_pairs; i++) {
+	for (i =3D 0; vi->rq && i < vi->max_queue_pairs; i++) {
 		u64 tpackets, tbytes, terrors, rpackets, rbytes, rdrops;
 		struct receive_queue *rq =3D &vi->rq[i];
 		struct send_queue *sq =3D &vi->sq[i];
@@ -3855,6 +3876,9 @@ static int virtnet_close(struct net_device *dev)
 	struct virtnet_info *vi =3D netdev_priv(dev);
 	int i;
=20
+	if (!netif_device_present(dev))
+		return 0;
+
 	/* Prevent the config change callback from changing carrier
 	 * after close
 	 */
@@ -5685,26 +5709,30 @@ static void virtnet_get_queue_stats_rx(struct net_d=
evice *dev, int i,
 				       struct netdev_queue_stats_rx *stats)
 {
 	struct virtnet_info *vi =3D netdev_priv(dev);
-	struct receive_queue *rq =3D &vi->rq[i];
 	struct virtnet_stats_ctx ctx =3D {0};
=20
+	if (!vi->rq)
+		return;
+
 	virtnet_stats_ctx_init(vi, &ctx, (void *)stats, true);
=20
 	virtnet_get_hw_stats(vi, &ctx, i * 2);
-	virtnet_fill_stats(vi, i * 2, &ctx, (void *)&rq->stats, true, 0);
+	virtnet_fill_stats(vi, i * 2, &ctx, (void *)&vi->rq[i].stats, true, 0);
 }
=20
 static void virtnet_get_queue_stats_tx(struct net_device *dev, int i,
 				       struct netdev_queue_stats_tx *stats)
 {
 	struct virtnet_info *vi =3D netdev_priv(dev);
-	struct send_queue *sq =3D &vi->sq[i];
 	struct virtnet_stats_ctx ctx =3D {0};
=20
+	if (!vi->sq)
+		return;
+
 	virtnet_stats_ctx_init(vi, &ctx, (void *)stats, true);
=20
 	virtnet_get_hw_stats(vi, &ctx, i * 2 + 1);
-	virtnet_fill_stats(vi, i * 2 + 1, &ctx, (void *)&sq->stats, true, 0);
+	virtnet_fill_stats(vi, i * 2 + 1, &ctx, (void *)&vi->sq[i].stats, true, 0=
);
 }
=20
 static void virtnet_get_base_stats(struct net_device *dev,
@@ -5785,15 +5813,14 @@ static void virtnet_freeze_down(struct virtio_devic=
e *vdev)
 	flush_work(&vi->config_work);
 	disable_rx_mode_work(vi);
=20
-	if (netif_running(vi->dev)) {
-		rtnl_lock();
+	rtnl_lock();
+	if (netif_running(vi->dev))
 		virtnet_close(vi->dev);
-		rtnl_unlock();
-	}
=20
 	netif_tx_lock_bh(vi->dev);
 	netif_device_detach(vi->dev);
 	netif_tx_unlock_bh(vi->dev);
+	rtnl_unlock();
 }
=20
 static int init_vqs(struct virtnet_info *vi);
@@ -5813,17 +5840,24 @@ static int virtnet_restore_up(struct virtio_device =
*vdev)
=20
 	virtio_device_ready(vdev);
=20
+	rtnl_lock();
 	if (netif_running(vi->dev)) {
-		rtnl_lock();
 		err =3D virtnet_open(vi->dev);
-		rtnl_unlock();
-		if (err)
+		if (err) {
+			rtnl_unlock();
 			goto err_destroy_pools;
+		}
+	} else {
+		/* The device may have been closed while detached, leaving the
+		 * queues stopped by detach. Attach only wakes a running device.
+		 */
+		netif_tx_start_all_queues(vi->dev);
 	}
=20
 	netif_tx_lock_bh(vi->dev);
 	netif_device_attach(vi->dev);
 	netif_tx_unlock_bh(vi->dev);
+	rtnl_unlock();
=20
 	enable_rx_mode_work(vi);
 	return 0;
@@ -6188,10 +6222,16 @@ static int virtnet_xdp_set(struct net_device *dev, =
struct bpf_prog *prog,
=20
 static int virtnet_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 {
+	struct virtnet_info *vi =3D netdev_priv(dev);
+
 	switch (xdp->command) {
 	case XDP_SETUP_PROG:
+		if (!vi->rq)
+			return xdp->prog ? -ENODEV : 0;
 		return virtnet_xdp_set(dev, xdp->prog, xdp->extack);
 	case XDP_SETUP_XSK_POOL:
+		if (!vi->rq)
+			return xdp->xsk.pool ? -ENODEV : 0;
 		return virtnet_xsk_pool_setup(dev, xdp);
 	default:
 		return -EINVAL;
@@ -6384,6 +6424,9 @@ static void virtnet_free_queues(struct virtnet_info *=
vi)
 	kfree(vi->rq);
 	kfree(vi->sq);
 	kfree(vi->ctrl);
+	vi->rq =3D NULL;
+	vi->sq =3D NULL;
+	vi->ctrl =3D NULL;
 }
=20
 static void _free_receive_bufs(struct virtnet_info *vi)
@@ -6604,8 +6647,10 @@ static int virtnet_alloc_queues(struct virtnet_info =
*vi)
=20
 err_rq:
 	kfree(vi->sq);
+	vi->sq =3D NULL;
 err_sq:
 	kfree(vi->ctrl);
+	vi->ctrl =3D NULL;
 err_ctrl:
 	return -ENOMEM;
 }
@@ -6646,6 +6691,8 @@ static ssize_t mergeable_rx_buffer_size_show(struct n=
etdev_rx_queue *queue,
 	struct ewma_pkt_len *avg;
=20
 	BUG_ON(queue_index >=3D vi->max_queue_pairs);
+	if (!vi->rq)
+		return -ENODEV;
 	avg =3D &vi->rq[queue_index].mrg_avg_pkt_len;
 	return sprintf(buf, "%u\n",
 		       get_mergeable_buf_len(&vi->rq[queue_index], avg,
@@ -7233,8 +7280,10 @@ static void remove_vq_common(struct virtnet_info *vi=
)
 static void virtnet_remove(struct virtio_device *vdev)
 {
 	struct virtnet_info *vi =3D vdev->priv;
+	bool frozen =3D !netif_device_present(vi->dev);
=20
-	virtnet_cpu_notif_remove(vi);
+	if (!frozen)
+		virtnet_cpu_notif_remove(vi);
=20
 	/* Make sure no work handler is accessing the device. */
 	flush_work(&vi->config_work);
@@ -7246,7 +7295,10 @@ static void virtnet_remove(struct virtio_device *vde=
v)
=20
 	net_failover_destroy(vi->failover);
=20
-	remove_vq_common(vi);
+	if (frozen)
+		virtio_reset_device(vdev);
+	else
+		remove_vq_common(vi);
=20
 	free_netdev(vi->dev);
 }
@@ -7255,6 +7307,9 @@ static __maybe_unused int virtnet_freeze(struct virti=
o_device *vdev)
 {
 	struct virtnet_info *vi =3D vdev->priv;
=20
+	if (!netif_device_present(vi->dev))
+		return 0;
+
 	virtnet_cpu_notif_remove(vi);
 	virtnet_freeze_down(vdev);
 	remove_vq_common(vi);

base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
--=20
2.56.1


