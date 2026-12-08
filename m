Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796714764;
	b=dkOxc97haht0gS6cCsK0hC6zXydodL2qRuw8TC0XnkCKAgrZOzVjil0H0jjSMZsZilrM
	 omzK3JDn1X9VXyf+cPHLFoHUwugpVonOWrvB6I9zNBu9TtTj7dib7ZBuQ/CXk/2mQ7hIO
	 Xp8AXv2iLaejIfM/oZo68oI5OVW84JV5yrHJ8I84n0mqSBSPDkx0xoJNEPhWFdF+j+7/C
	 fadK3INJm74yiIO3h3/10L6mCx14TyXLr72euL5vuwnPXZCzb5v4MazGVjtJR25RgtZn1
	 8Yeif2jvRCVUutcQMOaQcgD+toUxP1KovnIORheBU7vs2x50EuU8icDR8+pzee9/+Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714764;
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
	bh=460noLd1D04J1dNyURnyyXZ2EL3KwsL83TuX3Zwsf30=;
	b=nd2AHOnZudBSe9nErXF5v55oqq6XXlhLEokYfw4yjzAExz9P+YV3unMeyBhtVpjrSDPh
	 vDt/6uWN8WncWFj968QQqwPGREzEtF8+YtCKZh3YjIp0Fuf6oJswrgPRJ8oPpZ3F497E5
	 AufYZnQETKqwW1wB3ZDbZRzJ5sF5pmlTIeRCWHhNqgYdaWxxtdvpHCTQhmXSnSoLmTXQm
	 N5cBNeWugc2lLP/EqXopnkjdcm976M1UEoFUjNee3d0PVDa+rH0T1UoPfv6ToLwuoiAQ8
	 AicmbMmM8cB2Q+rpDQjcs/v0dDYgMzQd08aKtuEd7LPjCosWkMrXaqY039980AgcNUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=GeO+I2CQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.7
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010007.outbound.protection.outlook.com [52.103.43.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B60E606A31D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 07:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B60E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=GeO+I2CQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uFFTnE9FM35LDu/uoHsJv9efvr+UbfeM0NqckMADTs3TBMhbg5fa+E2lGxGmItBmvo3IZeBnvgZaVJ7fwSuVUEd2BuSzYlMD+Xxd0DdCOwyiRGeiuHqdBQeXmC3iJ18EQhaIZEePSXIUHWP8UOtxNBhs8+LEMRLvmQSrxuAGpUtyJYsriSuvM0Iu0JzPBs9S2jTT4x3P/AgTIWnd/wUwueUTc9NJzWGDSLGfEFcyPStH0hNyna7wU0GHBXSjVQjfcLTM4ecppJQhtq9coyX8q1NChoUyy8a8nctTujkQElXBGeJExD1Qm83wzyUWLuHe/J77vS0tTgM98tKrBsHeqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=460noLd1D04J1dNyURnyyXZ2EL3KwsL83TuX3Zwsf30=;
 b=wtFJdihBUw/BT2Ax0ocP2Yjkzeu0sYQvY6eiIkjVB9ylYYgh2sSks2jSajKgTQl2jZXPsYtD2G4fuZQHkQsiLk8t6wTssoTyz8uJqPflggztFDYBQ5NcAzuNCzhT5bFyGqEWmFZauNPBRiZbQUkAFn1Ijjl/rtvdZoHWH4KEDX/UAQFN84yO51nsemMTPcwhssGSscWndbUqiI6prmfYWpkGFM+Xuig3Pyg3Ryc4S+a39TqchQtIQlOMWB2cUeuDUbsU7zoD7WpU/s7iD9CTt8Y7XLiA3mwoGc1ZIvQ6PaOa41jVy8mHmbvbLNnXQ7hnxEc3IuJf1vIpKNn/j1Js0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=460noLd1D04J1dNyURnyyXZ2EL3KwsL83TuX3Zwsf30=;
 b=GeO+I2CQxvWW6U+UHwFAYzfgPyYNELnl1XQpaDzfVx7F9UvFp/KM/PPOT6N8BpYAjCC1GF7KstgMaOAjMddPwzT2ao8f2azv/fcrSsjOL9BbKvMvWqOLZtsUKpi2goxNJT5guYZ3iUD95s7hah6wfE1OESNJHHT8XkSm+WUawtbDPq3GyiH1Kqp0/0t84Ae/7qZ85TULzUowdZ1xl8cICF/TCdEYwM5UEg7aJaVQYTO0DUbMTGzVJdr2Sa4GYeDzmOENSEhcsnKNmSrJ4SwEtqgyCaZXcipY+HiUlFcyKZDiSSmhBObN016XEp4KsVQoo4ArvemBAL9akKXzOUDCEg==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TYCPR01MB11478.jpnprd01.prod.outlook.com (2603:1096:400:37a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 07:25:59 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 07:25:57 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH] virtio_config: initialize destination before reading config
	 space
Message-ID:
 <OS3PR01MB102515CC78631E1F54EA56CA1E7562@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Ruoyu Wang" <ruoyuw560@gmail.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, "Jason Wang" <jasowangio@gmail.com>, 
	"Eugenio Perez" <eperezma@redhat.com>, <fan.jiaming@hotmail.com>
Cc: <virtualization@lists.linux.dev>
In-Reply-To: <20261207060938.38533-1-ruoyuw560@gmail.com>
References: <20261207060938.38533-1-ruoyuw560@gmail.com>
Date: Tue, 8 Dec 2026 07:25:47 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TP0P295CA0018.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:5::16) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <d0de433a-8c21-4295-865e-f3d09e1781ab@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TYCPR01MB11478:EE_
X-MS-Office365-Filtering-Correlation-Id: a84b7be9-afc3-489e-f482-08df54fc801f
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24121999003|22091999003|25031999004|23021999003|55001999006|24021099003|15080799012|19110799012|8060799015|25010399006|4140399003|5072599009|6090799003|51005399006|40105399003|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?aVloTks2MWxrdDBjeEpqVzgvcytBbk9yK0lPTWh4UllVYk5MNGkwOVl3K0Zi?=
 =?utf-8?B?OGVGbXdFTnIvbG5OdzZ3ZmtqQ2FBdE53NG1WTERES2QxeWN6cUR4bW11VDZL?=
 =?utf-8?B?aFIxYmFiUVZQMzEvUDhOMkptbEhkL2JkcmJmY1RVc1pSQ1VJWmdNQ0JFNzA0?=
 =?utf-8?B?REFWWFpnbFJwMHFPRVR2NnRPTWxOTUt0dzJIVHkrNElmNmVHYWJWNzU4ZldG?=
 =?utf-8?B?RmZjNWgrdU14dkV3RjUwb01wVUkwNmQ5WmZKMTlsSFdOaWRVMkN1cWlTYXNL?=
 =?utf-8?B?MHJFdzFpblRwSWhZVUNNcElMc3dwbGJKaWhrd21lbUR2QjhoS29ZdlhXaEJF?=
 =?utf-8?B?L1F3cGR4b25pcGNjZksySzQwSXlaQWZsYkZmQnlmaHZLQVNrNi9jWXJPVGt2?=
 =?utf-8?B?R0hRS1VHdE42YmxGSHFpdmRNbXR3OHlkS1JLekZLdU1oV2NPNVRhOUtmeXBi?=
 =?utf-8?B?VUh5Z2RTZ0s3MEtaVk9QN3JZeGE1UHJUeFdKNmlFVnRXU1ZoT1B5MHN0L0dO?=
 =?utf-8?B?K2pJUkQwdzlPR21NY1B4MVM4MW5OeTZBYmJVTDVjZ3BjY290TUQ5eVF3ZEsx?=
 =?utf-8?B?NiswNHFBZ3o5VkU4S1BUbFZMUEtIMDUzaU5aS3pnMnBZSFhxbEg1UTlBeVYw?=
 =?utf-8?B?KzRyMlB0UkNQSjJlMnhKVmwvTTZidkY4TWUvTVVsbWNXc2ZKYW1yejY1eElQ?=
 =?utf-8?B?UlhuKzZIMkFDVzZHaUZ3UmdBalJVSnA1RzVwUmxGZ3JreDhnQ2lTeEk3dTJk?=
 =?utf-8?B?RWhHejFUZkxZWXRtMzltT09JOE1oWWJqQVhjYVdvTHNQUWgrcU9Xa281UkJl?=
 =?utf-8?B?TEE1dlJkdVFLdkIraEl0RDdFNk5mRFI0R1BlR2lWN2YzTE1Dak5WYmNSMmZr?=
 =?utf-8?B?YUxuUjhrRW5Mc0FxS01BQUxJa2xtYkFiMnNKOVJyOXB0azhxc21HMG0vVzhO?=
 =?utf-8?B?QlZ3QWtCL0YySFJSS1FnRFpudlV5QXdMbmtUQTRxYzUxYlJRUHVlYXJPZFhh?=
 =?utf-8?B?b0dHM3U4VWJMeXRwdnMwNjRYdVdLNDVoWWxUM2JrSGNYNkdhUGtxOTdFZVZj?=
 =?utf-8?B?RE42VWtPdzRYUENhL3ZzZlVmbE9UQ1N5ZFFpaHdFbjFTM1o4b016N3JKKzdF?=
 =?utf-8?B?RWpMN2lHM0NIT2JpTWw0YTJrTnhmSHNnYk5MTDNaS1JUeHl2NWtZVzNXU1Vr?=
 =?utf-8?B?Slc0bGhQdlkxQng1ejlDT3lyYnZ1UHpaWWRyRDdCWlpCT3R0K3huNm5oeHRI?=
 =?utf-8?B?dXUxTXFTK2gyeTFOY1ZQZFg2YjRPSk5IdWNTa09OK3ZTZTBmb08yaExqR2hy?=
 =?utf-8?B?WTM4L2pNYW1PMDJlS0kvZ011TFhWNjRFUzRnRWJ6VlVMMEhLaWMrcW5VcHJS?=
 =?utf-8?B?Y3U0WVFGN2lPUmlxTTlsQUcvV3ZoVWFwd0tVVDF4NjhXZ2g1MDdoMUI0Ty9F?=
 =?utf-8?B?bW5RUVduUXJQZWZDZlByaGFUckFMWmlaRVUrVW1lOFlyV0xxT3VEb1BPWGgx?=
 =?utf-8?Q?/mWyh6G6FH9ju7E6ygoGqJ2Z8w4?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RjdlNkg5SlVDak5TMllWU25JaFRoa0Z0bm1iQWpKMnA4YnRQMmV4WGNqVFlp?=
 =?utf-8?B?VTZTejB0RXpwWG9wSFB5RWcvVWlTSlorZDhWV0xXL0ZtUEhtcUdtcHlJV2V2?=
 =?utf-8?B?bWdmWXdpZ1BJZEpxbFU2SGsxNDVFZWRjaGF1TnhoekwxQ0JtdHlYa0NieVVU?=
 =?utf-8?B?SHhlQlQ3em81RWtMVXphNmdJUjNJR0JqS0V2M2dLTFVGZkVCMzd6R2g5Lzg4?=
 =?utf-8?B?L3B1ZVB1TTUvWWxQdFlET0tnNnR5UnBreDdpQ3pvZ29YbFpwN1ZPUU9qRXov?=
 =?utf-8?B?c1RyS1JYWVRxYUt1S3NOelVsRVAvVm1lMzIyOUNMV1FiTVQ4RUVSMGx3eXhS?=
 =?utf-8?B?enhvbmxUeGM0N0c1TE5yTVdnRkp6L28zTzhHaDZrbERCVkpxMmJoeVNKQU9l?=
 =?utf-8?B?bThLdURIN3lReUtLaE9JSmNSeUZKZUpiVVZNRTNQSFdybm5vdmJ3djd2cmpq?=
 =?utf-8?B?NHMyeGNSSEg4bERMMHdMVDRRdktDZWlERGUrQU5qRm5aTEN2MkZaZlZUM0k5?=
 =?utf-8?B?MzlWYVFkRTU4Vi9ON0JNcUc0ZlI1SjVqWE9XZ2QrQm5LUmNLRWRuMmR4eEdr?=
 =?utf-8?B?eDI0eG9rcWhBTldoQ1UySG5iLzdPSy9lbWtqaCtuUFBvYzVEajFaNFBjWDdK?=
 =?utf-8?B?cUpndG5IS0orVGZ4NHdwdlBoVzk1QjBlNHMzMHVPMGtzMUo5WkU1MTdPZUdB?=
 =?utf-8?B?NkljSkl1RmpkZDJWVmtRcEZRSEVKc1ZuQ1RWbC9ZVXloRENwRitJbFE5NjN3?=
 =?utf-8?B?Ynh3UjRmTzBBSUlydkovVWxIcVdqWUZIY2FaaU1hQjFXckVuOWFvSTQxWEx0?=
 =?utf-8?B?QnZicEZzZHA3SUVTeEt5L2dDSXFCVGdHY3p3dmh5QXE3aHhJZzlKMVBjd3M2?=
 =?utf-8?B?WGZaN3pTQXFEVlc4L3hiTktHM3FEYit4bFRSOHVzTHpUUnR0U0xPUEVIdTlI?=
 =?utf-8?B?Y3dyQndnRDluL2d3OHdCUG04UzdON2hVOGp5amJhYlBhSDdieXNYUzVtcS9H?=
 =?utf-8?B?YVBPWGpRQk5TMkpYS2xVRFhOOElIV2k0S0N2Qldvb213bUtGRmxkVlV0d0NM?=
 =?utf-8?B?dnYrd25vQmNFUG9SZ21SQzYvS2VLQnlMa2o0SDNEWThFS044VGZvZ2VYaFVG?=
 =?utf-8?B?R1ducFVaNGxUSmE4TndETU9vdGVGRE14TnM0VWNYcDVlbWFxeXltWDBja21L?=
 =?utf-8?B?cEp2RHhUUHgzcjVGbFNPckgwZzJsbGVsM1VGWTBvcWh2Rlg2NnFOWXVQNXhO?=
 =?utf-8?B?b0l1enFaTFBtYytTWnpFZGs0YWhWeUVoUW5pWXFQenlzczFIKzhKS2J6OWN4?=
 =?utf-8?B?V3FoNm9GbnlON25qR29RZ2J3ejBEdThIS2lUSjhpcFRsSkxVVTJhUm10N0g1?=
 =?utf-8?B?RFdVR2JueHRkaUc3QTAwTlVnTThTSngza0xQdEtLa3JQQiszcHk1cVA4K1h6?=
 =?utf-8?B?NkJuYjB5b3AwZ1VMbWx0bVkrUTUxWGIzeWtjeVpud2QvQXU4aGd1bVU3V25J?=
 =?utf-8?B?M04zVTRlelRnT3gySGE4QVl0RmtGRlRmWUlYRWhlQ1N4OFgybGhybnBHdmZr?=
 =?utf-8?B?SnAzTURHazJnWlpWVis1U2VobFY3U3JCWXVpR0F3V1FmRFpzQ1FRRzZya1Nn?=
 =?utf-8?B?SU9HNlk4SkRhSzhvM3BiWGhZMDdzdndISDdCN29VUUZGbys0WXFUeWpIL0Mr?=
 =?utf-8?B?NkNaeTV0K1FMY29TT3ZHdkUxK3Nmb1F0cUpxMFgwU0Q4QzB4VThSUG5DWTZN?=
 =?utf-8?B?RlJ6aTZ6TzhWVFpEKzhkb09ndXB3MDNDekpBWFpzdXdNM013Wk0xY2MzYnh5?=
 =?utf-8?B?eWRXU1hKZUREQXpkQklucDFuSUR6dGlNODJSOG5aUE96ZGdEdVJFbmRRVXJa?=
 =?utf-8?Q?nKd8jkbTdPwal?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: a84b7be9-afc3-489e-f482-08df54fc801f
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 07:25:57.2731
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB11478

> Zero-initialize the scalar read variables and clear the destination
> buffer in virtio_cread_bytes() before invoking ->get(), matching the
> deterministic zero fallback already provided by vduse_vdpa_get_config().
> Successful reads still overwrite the buffer, while failed reads no
> longer expose stale stack contents.

How can the caller distinguish a failed config read from a successful
read returning zero?

This seems to merely turn a read failure into a silent one. The current
->get() API do not report errors, but that doesn't mean returning zero a
good fix.

And BTW, this looks like yet another patch coming from a high-volume
AI-assisted patch generation pipeline.

