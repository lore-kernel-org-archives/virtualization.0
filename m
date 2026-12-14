Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797260090;
	b=Ez6hKQhqVQTeDOxgQ6L0tVq/R4IY9ityAWYjnZUJVY0HlSKBD6ZpPyG/OeEdf1Lzvv0w
	 3KaEEQja4i9MDKywjQPgwMPGvgahYkgwvIPrnGUFu5rSNRbWtCAvykCmK6Az3rXam+P+d
	 u+cKdlovMxPImbOiq94POk3rhvopbNdJ/Sh41NRtyeuVi5jSV9MrhiXIHpM1DYaXyybRm
	 qYqRKookictjVRNokyLMj4wltn3dm5sZvr1G8FstTqxggEOYRRddCfu4OHQ2ZckcVNen1
	 /PMn1JL63yraiTGMetF2lqnsLrNEakehohN1KOQCmgkoKAcPscqxfVjVs4OP9SEiKZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260090;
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
	bh=OvPwSqyXIiq5iPVeJ/8icjBD/vrydyUZ1LvuNPf+7i8=;
	b=y6RwisiqxPTQ2GF9RGxlOTGcE501yxlcPpn43GLFdeITKs3m9RfCffDHSdL9VjAq5paN
	 GI13fIBRqr7nlOvadoSfsVOOqNZpGZwWCP7uu1xtb+RXsPVhpFVq4sMC91BTId5ftTc1X
	 vjvBDlMhzxc9ItmusHSzH/JssS8clB/7+AV+UkV23zmstzp6zmvjPYnjvAcvVJ0nvyQM7
	 v1l76MRkqCmb42G4iSvZF4xSGWoBtb7rhm8Reswv67u3cqM6QK3x98vN+l/Ch99MRN2Cg
	 GhoHbbr/lZ5fWEgnTlcPj98fM1emN8hkxYpRM5UjEShPmftoSMkmH9EI5UkBJ/SsWDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=j0OGO0pz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.38
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011038.outbound.protection.outlook.com [52.103.43.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46FC606A6A5
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 14:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A46FC606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=j0OGO0pz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uDoKd+Krj3N+E60szg5HUjTXGl3RRlLsBbtnYrSRqceSr0m4mZYve/sXh76abNFC08i6DORQIUM2OtIVTSULNrJ2LvkCquN1KYOiQJGO0qcwd8Ikw5PU5zfB8KTtKwppAK9V4b03dUaOe+yvJw6WpqGQ+nEmbrbK4h7YOUniNMBOvtprAXmnXjHQQsv7dsp/kVkHKVaCXtQEgWahv1iyIhUn4dTZ1Uc/cu9k2VVDOG58hOqz7Lt3f6MTnW/MZ8UKT1QAF1OKhwxDXopRYqP5YH0KSvI742AOHzpMkkC16NutoXT2xKbG2NDN1EVQweibtQYRymZtPiPEpC3GVhW08w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OvPwSqyXIiq5iPVeJ/8icjBD/vrydyUZ1LvuNPf+7i8=;
 b=jf+efjnqWTKNZ0WktI96RvipzQ706/4qem64ixuaA2GfuVJL3PRBVH9yuufJ3GHDh68mpoMFf4hmSPIxgpI4JRKcDPg66EPFIW0ekeRh0zojoSLr3tsfyQRt2cZLUxwNcE+PNh/gpr1H5t04KB/ItVNKJ46sntMgnNbYLe5ESetcYSC8ZQBXbGRr0uP8A+WkZmz+QrXTV3jJfeMSHFPkhUZ0x2YjpT40rmvqW5FFSK82yk3SysthQxNERemaai2GTdIAPfY5Ed7yJ5GS1H1zPuzaXTcvwtVOodlGb+u8Ei5nYkFbykeq8xfU6eBL+WSDGdghMyHa1o54Lq81NDgVpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OvPwSqyXIiq5iPVeJ/8icjBD/vrydyUZ1LvuNPf+7i8=;
 b=j0OGO0pz/BUR/N1e9hbJcfgdph1c04LyMOJBQB352JEAsX+j29G/J84Meqe76r4baVjlsfgk2w/ekzFGyJAS+yMAlR59A1dVIu22DeHzOc7fUzTGpirFlo9mht95O9OPEGYmkbOZDvFNWT4w852sb8ebgBrjpfPy64IWJS4UCRJ3tH/O/eAHsyQl2HeBzBCHaT4G8S+r3iVJ7VVtXyT0aryZxl3I6tkJK58VyXed0ILZ1N6/0wjEp/STiRYNlUO25lb/NxYjFRGJBUxrCcGWpti0jPrHs0QicNapX/aCVf12N+Yflt54uz4H+iRFF6+qB2QezQpT4yzibiyyTRbRPA==
Received: from TYWPR01MB10258.jpnprd01.prod.outlook.com (2603:1096:400:1d5::9)
 by TYCPR01MB11865.jpnprd01.prod.outlook.com (2603:1096:400:38c::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 14:54:44 +0000
Received: from TYWPR01MB10258.jpnprd01.prod.outlook.com
 ([fe80::c9dd:461:aed9:cdc7]) by TYWPR01MB10258.jpnprd01.prod.outlook.com
 ([fe80::c9dd:461:aed9:cdc7%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 14:54:44 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH RESEND] virtio_console: Put device on failure
Message-ID:
 <TYWPR01MB10258E440377EE81DB9C91AB3E7502@TYWPR01MB10258.jpnprd01.prod.outlook.com>
To: <michail.tatas@gmail.com>
Cc: <amit@kernel.org>, <arnd@arndb.de>, 
	<gregkh@linuxfoundation.org>, <fan.jiaming@hotmail.com>, 
	<virtualization@lists.linux.dev>, <linux-kernel@vger.kernel.org>
In-Reply-To: <awbGObIpMjR21JSC@michalis-linux>
References: <awbGObIpMjR21JSC@michalis-linux>
Date: Mon, 14 Dec 2026 14:54:38 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TP0P295CA0039.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:4::8)
 To TYWPR01MB10258.jpnprd01.prod.outlook.com (2603:1096:400:1d5::9)
X-Microsoft-Original-Message-ID:
 <b4f23197-e1e6-4b4a-9f71-d798389180a9@milk.local>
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
X-MS-TrafficTypeDiagnostic: TYWPR01MB10258:EE_|TYCPR01MB11865:EE_
X-MS-Office365-Filtering-Correlation-Id: f04895b7-62a9-4aef-ac63-08df59f23016
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|8060799015|25010399006|55001999006|19110799012|15080799012|5072599009|23021999003|25031999004|6090799003|24121999003|22091999003|8022599003|41001999006|12091999003|3071699003|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?Y3ljYnRSRWF2cEd4ZHAxUHRibW1mR1ZyaFdEYk42eFUzRzFTUWpZYS9CN2RF?=
 =?utf-8?B?Wlc5SUJidGljaGJQV2RsS1NQam9hMFZZdHZleWpJNWIxNFRxRHB5TXBSVlR4?=
 =?utf-8?B?M25BY1dnMUpFdEk5OVVtT2o2OTZncW5QK29LaVlOVDE0b3BEalJ6dDRNREdl?=
 =?utf-8?B?SzQ4cWV5S1FQZ0lhMm9aNU1xb1pYa1NEb0tOa1YvejQ5dFhtN1AxbXBxdVpk?=
 =?utf-8?B?U1V5NlZIZUpQNGlPclpkRTErSW5IMWhqVEpNR01tRHBOTjlqR0ZzUUp6cVZt?=
 =?utf-8?B?dUUvWnB5UmFmQWl1WXRVK2tRYkZlTWV2NEp2bXd6cTlCaFV0cExpTUwvQUZG?=
 =?utf-8?B?VldSV3YyWmxiRFZCUCtDbjFKbGw2Z1NEYkZrTStnaW1Hc285b2RxbXVLcXU3?=
 =?utf-8?B?LzJYTlFNMXpDbVZFSU5hVFpmVXpTUGFOV3MzdktpMTUvb3E5aURQZnJKSUlX?=
 =?utf-8?B?NzVSaFZ2eit6KzZXa2ljNSs0V1l6ZStTa3RUa0ZtNEk2SXdhaU1TQklJdHhq?=
 =?utf-8?B?K2ZlYzR5WXFFMWFqWnE0bmZEVDN1bkR4Skd3Z2o3VFlPWGJIUSs3b2ZXM1pw?=
 =?utf-8?B?NG5Tck5oWS9rN0xoSFR3RTNKa3BPYkg2aVA4a0ZaQUVneHhoazNlMVVIRjBW?=
 =?utf-8?B?aG5uTW9NNzNrcGh6Z1RhZFk3a0FqRmY1M0Roc0hkekl2SXVjQXVISFlkWkJY?=
 =?utf-8?B?OGdVbFczSXkzOE9YQi84cWIyVW9NMlVGazlrQ1o1SmtkNmtJektETGhhbzRo?=
 =?utf-8?B?dWhuR09HNTNmSXVtQU5SQXpVQjZjeXRwVWNzaFdSeFIyOHAvS0ZKRER2bGdO?=
 =?utf-8?B?bCthY3UzVkdyaVVFV0JzV3R0NHNKdzNYZE1JTXAreFlOSUFzbnBuUXRrbFNo?=
 =?utf-8?B?WGFjTWRFMlppcjZnRDZNRkZKQjBwRm1qY1hiUCs3Ujh4cTJZM1E1TWExUjFz?=
 =?utf-8?B?VllZV3FaSXZwSk9MU0lSNkIzRTVJY3l1RWFTUy9Ebk1QSGxiUTBoc1VNU1VR?=
 =?utf-8?B?MjNzNm9CcVN3SzZqcjRLeTJvcmo0MlF0anNFdUdOK0Z5bEdNcDFobkcxRHFQ?=
 =?utf-8?B?OXVvVXh4QW1wRWdBU1VNZUJuanhFSWo2SzhjQ1hFV3IvWVRrU1lHems0bGlT?=
 =?utf-8?B?UWlhcVRXZ3o0ZjcrZisxSWZOZ2I0OUZsYWNOV205d25tMkZudzFqYldIby9k?=
 =?utf-8?B?QzRXL1BGa0pQSStQazNzWkJjYWNrS0g0V09VZnBzY2pMeVVhOEtRQUtzWStH?=
 =?utf-8?B?bWttZ1BaNHRXelpUWjd2blZ2MDFRM21udlRxQ3AzakVUZlMzbkV6WllZeHY2?=
 =?utf-8?B?WU94NUtibWIrdnZBSnBmZ1hYeThmblB6V3M3TThhb0RNeVRGRlhPVy9ZbThJ?=
 =?utf-8?B?am5RMGQrVms2RzdHNU1rQVdpTkN5NFRPU1VXcktoMUtjOXdLTkpSQUdaN296?=
 =?utf-8?B?bjZVcVZDOHNOQWtOLzd6NWpHQXZDa2ZJOHlJNmxqWnpTVXF5WHlnMnovZ0pl?=
 =?utf-8?B?T1pvRzc5b2U1OHJ6eUord2N6OWpzU1RseWJWNitqRWozNkdabEhvVUJYdjJF?=
 =?utf-8?Q?d+4oe4ESXIMq5xziO+FNH8qePCYCz5Q9CxgYZo/Y/fE1S1?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Rm1xbVE0VjRJQjQ1alhUY0tsTFdmMzdwdVNycFQvdEJHV1Q0Z0RsbWtmMEp5?=
 =?utf-8?B?M0EyemxPR0hydjJlYnZVWHdjWDRLYS85U2Y1S0QzOVBmc3crTFVqbFM0TVVu?=
 =?utf-8?B?RkVpLzRDaURxVEgxUzVaTXRiTFJaeTk0NzFLaTJOY0I3Wnl1ZUNKb2l2akxH?=
 =?utf-8?B?NjVNZmZCRUhkT3pWZmM2RVJUbWk1b1hyNFFoY0FLaytlaGorbWxwY0hWaUJR?=
 =?utf-8?B?RzVSWDVtazVRSzIrOXRpZHRoSHQySTNpbm5RZWNNSnFhMEpIaWQwUGc4RlEz?=
 =?utf-8?B?cVJXU3FRdHhNVXY1UXpyRmtMVVl6ajF6ZzdQRHlSdGF3N1BjRDV5dkpXU01K?=
 =?utf-8?B?N0NjZWgvL3RsSDhPZ3g4U2gweU41ZURmZjZpUzMvekJnN0RQZ3hWZUFJdTMx?=
 =?utf-8?B?Q2ljVnMwNk5EQkdjekdJd3V3TXBIS001SWljSnFSQkVsMDBXd1Z5eU5TVCtV?=
 =?utf-8?B?YzR1bDd3aFdTR0dSSWNFSStXUG00ZzNvTTRsWU9pRzBCL0ZXVWNkbllIeGta?=
 =?utf-8?B?TmJOUlB3eXJCMnAxTmhYVFYwV1l6UDlvZVRwWmJkY1VkYVV2NlczSDgrQVFs?=
 =?utf-8?B?TjQ1ZTh2aXV5UkpuMlpkS1BveE9YM0gzby9vUFN3NzE1T2Y4OXlWdFphaWI3?=
 =?utf-8?B?VEhxVUh1N1FJdEswaWlubGdud01rdnJGSGVCSXdlbFFIZk5GRDFrZENwcWRO?=
 =?utf-8?B?WlkrTnFMdU1rdHdJNUFoL1AzZCtCVE1nMktlTjhmT3YzTHFHek00WjhzQ1R3?=
 =?utf-8?B?cjhRcmdSdlpRcUR3NWIxL2x5RDZ1bVpjdi84L1ptTlZxNXdSb2hTMHJQL2F2?=
 =?utf-8?B?V2xrZmY1ZnlYemZqVXVkRUhma3l6aEI4c2FyeXZ2N3lzSzdIRTI5dFRtdFR6?=
 =?utf-8?B?cDF5dVVwL01NMnhiNkEvWXdMeHZiUWlkTTlOSVpPYXVqajJxeDNKSFc2Y0t1?=
 =?utf-8?B?dVc0amdOZ2hsazZ5bm9YYy9vVVpFWW9DK1l5N3liSkNBYVdwVmpNczF3UWJp?=
 =?utf-8?B?aFRBT1RRZU44eU96UkNoKytZZVhBOHRiaWR6Zk9sMGo4S2R4UlhhUGxzVk12?=
 =?utf-8?B?eklBOEl3ZzRyWDNEVFZMTXNneHkwZnBISS9iSW1IYkN6cTlVTWxMQnpTODk1?=
 =?utf-8?B?R3p2dE8xVCtzSVprNGdJQlMzanZNWWZWS1FGaDkzWXRaYTc4UkF3UUoxRXhp?=
 =?utf-8?B?WTJlNDRmaXY5NVEyd3c2c2RVOTJqME4vWlNBQ3RWdUl4TjQ3Z1krQVd4UU02?=
 =?utf-8?B?NWVFSzkwVFdFd1JPMTVPdTFpeU5oYjlXeCtYTk9CTzBwcHRiMnRCVE5KbHdL?=
 =?utf-8?B?VE1nVDJja2tHYjdtUHNFSEdaeittUHZoTXI5TFN3ZW1ITUZiZjZWbUZQYTNP?=
 =?utf-8?B?MkhFcUl2Y3ZGTUQreEU0T2ZaMm1ucVVrVWNaSGg3MkhDVDVnTndOTTJNTDBJ?=
 =?utf-8?B?RldIeHBjT0pxWCtPMm0wZFpjMHcxSTc3NGhlcjZXNVBYWFJxWmNUbFZFQ3NK?=
 =?utf-8?B?d0phb0RRcnVSeXltTGJPa29hcUN4UEVFOTBRSjlmNzNkd0VPMU5xOUM3dnhj?=
 =?utf-8?B?LzZLOXh4UFlRNlRERzM1d1dNUVFoL3ZRQW9iSGdWOFpTQlJrLzF5N0dZV1ky?=
 =?utf-8?B?cStxcDZMa2Y4RVZoUWxhenJxaW1uSHgrdnNLQldvSGdvRDlDSDFpVmtWVXNY?=
 =?utf-8?B?c0d2SXFBbEhIcTg1UUNyUVhXWTJ2K1cxMWI1MERuQVNqV2tKbi9WODdpT2lQ?=
 =?utf-8?B?QUk4bUlZbGF3VEN4YzdlekR2MXZzbVJ5Qkh5cStBQXVQT0YrSE9iNk55N0ZH?=
 =?utf-8?B?OEFHSmRPTFdpcGpJNUNPbWttenVSY0pBeFpKK2RoWUdBUTNEMWp3cjVya0gr?=
 =?utf-8?B?QmZDb1NvWWJaeVZwWnVQM0paeGs4UGhJUERod1phMTNRRmc9PQ==?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: f04895b7-62a9-4aef-ac63-08df59f23016
X-MS-Exchange-CrossTenant-AuthSource: TYWPR01MB10258.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:54:44.2316
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB11865

Please cc mst, as this may go through the virtio tree.

Otherwise, it might get missed. :(

> If dma_alloc_coherent() fails, the buffer is freed but not the
> reference which is acquired before calling dma_alloc_coherent().
> Fix by calling put_device in the error path.
>
> Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
> ---
>  drivers/char/virtio_console.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.=
c
> index 62eecfa61646..de83a8a61a8f 100644
> --- a/drivers/char/virtio_console.c
> +++ b/drivers/char/virtio_console.c
> @@ -451,18 +451,22 @@ static struct port_buffer *alloc_buf(struct virtio_=
device *vdev, size_t buf_size
>  		/* Increase device refcnt to avoid freeing it */
>  		get_device(buf->dev);
>  		buf->buf =3D dma_alloc_coherent(buf->dev, buf_size, &buf->dma, gfp);
> +		if (!buf->buf)
> +			goto free_buf_and_put_dev;
>  	} else {
>  		buf->dev =3D NULL;
>  		buf->buf =3D kmalloc(buf_size, gfp);
> +		if (!buf->buf)
> +			goto free_buf;
>  	}
>=20
> -	if (!buf->buf)
> -		goto free_buf;
>  	buf->len =3D 0;
>  	buf->offset =3D 0;
>  	buf->size =3D buf_size;
>  	return buf;
>=20
> +free_buf_and_put_dev:
> +	put_device(buf->dev);
>  free_buf:
>  	kfree(buf);
>  fail:
> --
> 2.43.0
>
>
