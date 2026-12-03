Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796288406;
	b=DG56YooMtB2KW/adIFWXXW4KH/SeP0fbSIDd6zlvPoCUbP6ZL4hI7ICBZQgsKu4apVoc
	 6XlSLGj4K5K6uwXM7A992wAHt8uy5KL7ZnhMA25mgxDc7ITc66nLpS+v9yIh0A6W/Vatl
	 6lK4jSvl0BWEfWD8LVkIcyeaAyNCXwai8qgAQNh8jU9LjEv4kH5Sq5tvmqXCrQnLM+4Pt
	 0WbbL/SrjoOZtiR7bVeLEQzsfQZvHz35D/tTM62lGrs7Xcza0zeqvkMkivWCyE3AQQozh
	 hWjsLndsFE4B0Vl8he0l/NhLYbDG0DA26t3VBlIjuD1YFt2AvvSjlM5VtZ9/CUkcVPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288406;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis;
	bh=MSDsvXaX9P0wIF+HS6KWlZRlsSsTriLWnvPNTxUkR5U=;
	b=UoQuv1T2fMkQu+cmwqw3DT/jScYcVzRnI4YmqQNiFngsnI5qpI2kGaV/4DFYAjP42Adj
	 eo7KalL3ZaNyJuj9BlaiurfjprS9l8gWKalTXRsLslZL7d4AD2w64HvYkjJ9f9M8OBdUl
	 polhL7XJQ7IRXdD7j73fA1LHn1aScSc0NFoZllo+sMm3Btny4Nt9Upku4ApTqMKKQ+dbR
	 vaBq85yAgyeB2ZB+BmvaSOeQLWqrwt/NQLZtEpiWakKwA7UZleRvNwF/4FDY4tj4N0/5R
	 Nv1Frjv8XkihQTuKp1FonwywgaWnR/UFNBlxYgNHQTlWcwhaSP/cNTx1wY2JYIpcpng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=qOEOh2hK;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=M1plgCJJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EFDE606A33A
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 09:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EFDE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=qOEOh2hK;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=M1plgCJJ
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B312Sul2473944;
	Thu, 3 Dec 2026 09:00:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=MSDsvXaX9P0wIF+HS6KWlZRlsSsTriLWnvPNTxUkR5U=; b=
	qOEOh2hKx3VH1HBhoqUrwXCV9/7nX2nhiqlKeo+MhBKRW/8O4aGl7PTK5LiAq/HW
	dZE+HE1lfqiTMfL2WmHVkxa+16qHDnodWtiTg1mtMdlAy59hm45NEKFHl/0d/2EP
	uR/mVKgW6E4ckCotP+6cp8ZxnLdaXgVZG0reEGjo3Bg0V/COAuOoivxFBdfuziCn
	PHys+vRka1uGRUSbgFdhzrcsXiDAfO5/BE5m47PRqOdO6hic1/OmdTnwx5jKfYa8
	LmAS5DRngMXYBAwPcYMqXqEqr3ahvqfPU88seYkwsA7Auhh2KnU2qKzK2gDhP0bU
	L0R5Dj2Sn7uZu/kZ2/fQ1Q==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4ja827taj2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 03 Dec 2026 09:00:03 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B38mPtR292649;
	Thu, 3 Dec 2026 09:00:02 GMT
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012035.outbound.protection.outlook.com [52.101.53.35])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jb3ham97k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 03 Dec 2026 09:00:02 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aVi8WDvRLHp13K5xid6IMqbZsFyIVPqH+2n8eliVjdWjeKagqthKEXfuNBYHz2iShR2O4IaAuyFYuwUCz+eEygjA24DjIcMHGBC90XfuapnWohd4vCtcr9FCJD9mT8Y1AmVDf9sqNO1t4vaLLYFeD3wvdvxUmZ2PaqsfugWZcTJSBJ5dUZUWT6ImStknHaYcmMsnKtbGxlLVziAkKR8ISOvRNeeTgL4FWAgpe6HW7MRfwp4Kw4z9SxvhMgX1bQYQN/plbGwTzbOC8Qhhph2tS7FkD5MalehwAOupbb4PDK1IsyWobBFFmU8HZAwr2bFQUfxT7KszfHIDkdTlRiHgUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MSDsvXaX9P0wIF+HS6KWlZRlsSsTriLWnvPNTxUkR5U=;
 b=lcgutaEI2/nOQdusGBgik5AGWkCESLLmdUTRb1sMSO2N7LH8eQlx9XbcH7v/rQ3eP3u5tZrTxPVsgScOo5X/7JeofQuiX3pG5mRHvo6R5Tlqx5aXTzQ1Yr7WACvT5qXSdMZWBumBliPi4W1bNlpW4NPWIC3uFmtlfq8p7NVYKBuLdxhctCAEewVgYmU1yrwHruXJM1kILoubLjepm3QJUh8fkvjaXYBkb4QGMUWZmpOvudfHH/VqcT4gtBfB7eU6CQHRAMWrG9ehidiI0gSRZisDU6hCuQ+Bj8JHhoANBagu+bBefOwn7xCXENYvSqv6q4Hq4ikjAR8Xg0UekxA12g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MSDsvXaX9P0wIF+HS6KWlZRlsSsTriLWnvPNTxUkR5U=;
 b=M1plgCJJaAqxgw2tXOY4GzhzSu9wcUHEahTpHZxYMOtZeGNqdmjmy1qppYJ9LxnmVP5/cq2K1wI8ckQWdo/DfF7XDYLyS6pEJB79AhkZbdNy/ayaXrgxHNSnvg/Y6zxOpiLcW8cEKGd8Cm7pk1d2zDGO7kFJDoZ6cbYK/rqtvQs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from CO1PR10MB5506.namprd10.prod.outlook.com (2603:10b6:303:161::7)
 by CH4PR10MB8049.namprd10.prod.outlook.com (2603:10b6:610:240::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 08:59:59 +0000
Received: from CO1PR10MB5506.namprd10.prod.outlook.com
 ([fe80::da72:a0a9:5f18:cda4]) by CO1PR10MB5506.namprd10.prod.outlook.com
 ([fe80::da72:a0a9:5f18:cda4%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 08:59:59 +0000
Message-ID: <7b0f7feb-75d0-4041-9660-3b53b6c177ec@oracle.com>
Date: Thu, 3 Dec 2026 00:59:58 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] vhost: mask the in-order used-ring log cursor
To: "Michael S. Tsirkin" <mst@redhat.com>, fadouse@pm.me
Cc: Jason Wang <jasowangio@gmail.com>,
        =?UTF-8?Q?Eugenio_P=C3=A9rez?=
 <eperezma@redhat.com>,
        Linfeng Sun <linfeng.sun.dev@gmail.com>,
        Fang Xieyan <fangxy@xiaopeng.com>, kvm@vger.kernel.org,
        virtualization@lists.linux.dev, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261122-b4-06-vhost-in-order-log-oob-v1-35efdba8fbab-v1-1-fc1253d60351@pm.me>
 <20261203035348-mutt-send-email-mst@kernel.org>
Content-Language: en-US
From: Dongli Zhang <dongli.zhang@oracle.com>
In-Reply-To: <20261203035348-mutt-send-email-mst@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BYAPR05CA0053.namprd05.prod.outlook.com
 (2603:10b6:a03:c0::29) To CO1PR10MB5506.namprd10.prod.outlook.com
 (2603:10b6:303:161::7)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB5506:EE_|CH4PR10MB8049:EE_
X-MS-Office365-Filtering-Correlation-Id: 9dc90cf2-0723-4bbd-49f0-08df511bcf66
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|4143699003|6133799003|18002099003|22082099003|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261009223027099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	qluFcv3XjIVsh0S+ijNcHjQp6+bt0gcSJMnvHzCTvPRTQRW4b37vnenckW7Xy9OPDSwLHN1Bud7SSKg2d66WuGI3C1gtOjo6s3pEkY2r02ZeFnZY7dRtQgsVKH6DJhVqAdiQL7WXbN+OsNHR+ijcbPGaQMhBilTzMMcx7gn/s5VAQ6JJ605rO7hi7sKw3tPDO4WZoiPma1G6285G+WOz7xfQYkWRTi20TAbMyciAxOc2I4DUudiFN9qQz3MzCCNT7VsV4DLIUw5lRGcxnHRbxJTFPGg5MTAXzl5xF53JgJ4+eGgJKff8/D19aBDC0qXr0yYNpWF/G+G9gn51icsaQrcBHypty9gFblwKGr4nMX19eFXnmbm69v1CZ/CYcu6aFo7Fx7iFqrSE1arPaEBHrJLpQAK3Ty/BscqUzbQLGmm/hmzZFNdjNvK9jGbbJ0S80pEY7v2+VUeohPZQvKJZYbiEcKgCe9ZJqXLIlgdZmMFL0MDNbIoMEIy1AoLMSxreA/AX4qE2gOvDoqzglrpmaY8F32G/9XnUfUWXs8Talp+8kVh8eiWiynBSs2S8oHQXO7+ax5fyN6lToy4Ys9ZRE8X5nASoZ9C4wB1qfUHT6tqfXEvJD0WwihT8tWlM9QK+f4gjRJBX88zvhWoNWjaZpbOo5IASzRO5YnGQAErewHk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR10MB5506.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?My9PWUJYeitNNWVGMjZObmt4N3kzV1UxcE1VcE1lRzIvU3lJNktUbW5zRTRT?=
 =?utf-8?B?UmhQbXpSWlBKcUJxL2ZUcURLVmZLS3p5VGxyN3NFUUgrdTRLcDRZQy9pZGps?=
 =?utf-8?B?YU5tR0Ivd1lSM3ZYb1ZvOWdIZ1h1V3V0TWQ5N21acnQrVTl4Q1pibGhlTXYv?=
 =?utf-8?B?c2VRWHo5R0VCZmpMUlB1UmdKcC83UFBZUDkxWTZkN0lpSnJENUY0ZC82Tlpo?=
 =?utf-8?B?NVNRdk12OVNJcUdEWENkbk1FcUdzY0FMUDlKendZam9iRVpYNjFMNmh3M1Vi?=
 =?utf-8?B?OVUyWWhvTEo4VlJ5UWZYb1VsRTFtVWRUQk04QnZ2emdCNlp1RTV4NTFNWThM?=
 =?utf-8?B?a0VjREIxWHpjcE5tV3ZuZGd6YVpTMG45ekV2L3gyaG42d0YvbWV6VTlBazM5?=
 =?utf-8?B?MmVoZ1g4M2szY2g2SzEyOHc4RzBsY09EN3FnaUYwRVFydjJqbXJrZHBzcCs2?=
 =?utf-8?B?YU9idklQcE4rV3d1VGVubkNBUXJNNUppaWRPTUxjamNJL1UydmlPeGIxTmxY?=
 =?utf-8?B?eUEyL01qaDhvR3ZvV1BFSTB0UzZOZ0F3ZjZ1blBoNGI1S0VqekFyM2tIREkz?=
 =?utf-8?B?QTdwNE9xWER1SVF0V1BCVVVBVFk4WFNmSHBXc0VGc2RSM2oxSVpDL1REempJ?=
 =?utf-8?B?Qy9OWDhWOUdkWHk5amFIeUIzUUNGM3czTUhSSmNtc1E3RkNYN01XZUtILzNm?=
 =?utf-8?B?bWNyZXJXVGdzSzFIUjdHOFdaTktnZEZKQUhJTkFiNkxZaVFyVGJQazJMOSs2?=
 =?utf-8?B?cXVLMlN5NUs0ampnK1dGWXFFb1d3c0Z5ZGg0djc3Y2pTaWZQVWcvQ29INGtP?=
 =?utf-8?B?cHZPcy9qZnJtR2VxVDhUWmt2REl4ZW1WS1hucFlsKy9Oc1pFTlI0aU9DK1JF?=
 =?utf-8?B?cGpzeVUrN3QvZ25GdEVWeExnbjBYN1NCR0NpK2F2TURTbnZTSnk0RGhMeGVR?=
 =?utf-8?B?bW1oUjYvSmIzeHQ3anpWaHIyUWxGMUdIWVp4NlZEdjg0WktSZ0V2L0d3MitW?=
 =?utf-8?B?cy81OGYrcm9VVmd4RFlLWUxYZHZNakNENXliZWQ2S1B0Vk1QTFpPb0k3c1JV?=
 =?utf-8?B?cEsyMWpyNnFlWFFLMURTcW9OZlRaRnZTdzY1am9ndFJzejkvSEcvbEVNQ1F6?=
 =?utf-8?B?bmYzODdkd3hmYk1NdlE1SmIvdE1tOEt6a0dSWG1laVk5c0lPVE9ZbTR1ZGcz?=
 =?utf-8?B?clhzOGFYNUNTYUY2RXFDMmg1b05VODI2K3JRL1JwL0ViRWZLblJEeUU5MVV1?=
 =?utf-8?B?LzJpdkhFYXhlZndyT05PWW55Q3dFbUlJdzdiejArYmxoK29CamdJS3BiYWt4?=
 =?utf-8?B?V0JZZzFnaDB5ZlJvcGkwOXowMXlWZjQ5UXU1YkJmMCs0b29Samc2eW5RMFI3?=
 =?utf-8?B?TVlGTktlMExSZVhQR2JVck1YblUrdkhmU3FjMUlUNW1HNGNKaVNHM0ZZVlRD?=
 =?utf-8?B?WThORXgxVzEzNUNTUjljWmJyTnU3bXpiTHpYR0UwRmJ5OTNmKytvRVpYTi9F?=
 =?utf-8?B?ZVNHSTgxYVBvMzJScTZ0ZGlrRllmdnBoUmtIWE4zQlQ3bU5VK1ZBbUlwZG9r?=
 =?utf-8?B?MU9pZm0vVGQ3V01nM044MUFoK09BTlYzdkRGa1dPcUdpS3kvSHhkS0RvK3RZ?=
 =?utf-8?B?UVB0cTdnWU40MmpROFBlbHF4cTBPOUMxcjducFdnSWlmWWdIaGx6K3kzWVVN?=
 =?utf-8?B?WEJZbHlEanlWQWpEckFFaFY3RHhoQ2daV2Y1RDNvZVBnNHVmM0pwY2FvWUE3?=
 =?utf-8?B?cWtSZ0tXc3lwTEoxSFRIRWpMaGpHZnV4U1czVHdRL0J1ako5Slk0dXIzMUk3?=
 =?utf-8?B?TnlCUHA1dld0b3lwcy9SNTR6RmFZUWVsQnZLSmtMeWYvMWRrK041ZXZ1SXhJ?=
 =?utf-8?B?K1lGS2dST0VhZm1kcjg1WGI1NVFDb2hraWcwVFFKQXoxL1N3UGI4cksvYWtV?=
 =?utf-8?B?a3V0aGRWYnUrMDVEUGtDeW5IK1ZzMUJ6VWc0TWxqWFZzODlrOTRNNDNKVGwx?=
 =?utf-8?B?NC9WdVlDQzJyN1pGZHBYS0N1Mk1SaFJmNGpuVjdtbitCenlqNE9VYUFibmQw?=
 =?utf-8?B?eTR6SEFxVUJqMWdsUkc1MnJUTG1oYzJZbFN3VkxmUEg2WGpTaENwQWhhaXJ4?=
 =?utf-8?B?T3VrLzhhUWFRNmdOYWYyUXRLTFpTRkxad2VOejVDUXVvNmRobGM0NTBlZktB?=
 =?utf-8?B?WWk3M2JUQkJGd0NFZFU2WEdweDFhM3RNM0xwYzBvVjRNN0lxQ2wzZ0NHUHR1?=
 =?utf-8?B?NVAxQXB3M0ZWNmpFaTYwV3IxaHRLbEMvNitiSmlCbkMvQXdic1JLakF5N0d1?=
 =?utf-8?B?dGZwcGZFSjNwcEFqT3B5MDZzRFo5REpiemtZbXVXVjhBZVExNTZHZz09?=
X-Exchange-RoutingPolicyChecked:
	KsHZrB4MpsiEVeIEawupVVICqr2i6Nr4aJHnVvs7dQi1U/Or7ehKURrRM4AwsvvNosK4ptMzPpGjmOOYQmdouk29dWEKfOfw1aUkgmyn8y/6JAy6SZ5fEBDvN5JbmWX7UMsEenGbZUxj/RaMrM45aAX2CdWohS2+EKjeaNyJ5/1VLV/KBtV+j9bzclqU4qCB/tuLQhsj4m89YyEG+os+KktLGPRkmebln53XWYcJo687D5jn6tpyAp5ZlVavfAhVFblBP/eRznpz0UqFdhDtY/P6fi1Xv9glV2IHeQnFq9Q68wvpM/rymHhbKEvBbxPl6932x1qofSPIsWXW4BNG7Q==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	AURKbSVjgR/Vxa01npx4I/vfQy3FRp2oeY6onIw3WEeDquv02OyGoYQME97VQugzjMuVwB2cUQX0qZF7SVbPwNkygOZUFc1C2T6G+rIiHp8B7KQuDtLwhrn5rxkqbsTDcvpm+uIT0Pcbk1VxEzqqBUg7l9saj4yMnvMs4lSrL2VALUr/4sqP9BEvtQu+ir425qnHBQ+l+uTbkUHKJ5UU+hxpWNE/RVYoCm7q/30TjuFj8fRBhK9WCjVoh9MokLzCPmyJbGkPFdu6/lLV+y+rrytQzMYSIOuCX4bD+jmAVwU+ySLeZvQcXbtl/l/5vqrQ+35NlS3M4f7L5hNrDGXmeDPnw6+s+MB+TzE1fZxivzhjTsCSFSYv+Sh/4+uQY4mev8hEVBiRJC1lFn0Wl4PNqe3xgpZgT9o7J/zRYOhxAuk4CMQfE9dS5tp4KjtCSfUHcaDxKIoJ2K60Wyw9f3amb5DgWfDYgC+TIzHG77BeQg/gVvVyZwn13IejTmVA85zOtODyx/aAr5ZgqyxQa9pMIA2UJnhLIjCpueo0xXyHrgymHdh/WyYl03vkiBxoRDZkJPIymYsziV6F8Qh5nTELvWJnUdi/xS5bEgIAaQ3/ACY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9dc90cf2-0723-4bbd-49f0-08df511bcf66
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB5506.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:59:59.6888
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BeYhGgzYRFKXjXnLYL0ZTkEe/TKeaMltXDLTt2zQDna20VyhTnqi7r5Qr3ZDihlU2OGpo+ahBpg8BlftoQaHJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR10MB8049
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0 mlxscore=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030035
X-Proofpoint-ORIG-GUID: HADFf9LJGGWekqvYnVTXBqFvhcUBNM7D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX3bHRx+ZgP6YO
 TI0QMvMp+b4UlxQBwxkZAOko2LmWhsO/zHZfQsvixtGQ60iwEpfBdgBvFMk9QKpxU/LaWSAJtC9
 RXBlZ/qJCWzqifM56lNyjWUGYsXaC4n/SSE80JrnkY0oliwq/D1W
X-Proofpoint-GUID: HADFf9LJGGWekqvYnVTXBqFvhcUBNM7D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfXw8ZhHfeCCw5s
 6RdgKNKZ79P8k7VKJDyY8Wv1PwvxwcDo3Kd/Ra4V2awan8zYoFrQ3KTIAd7MV29SbO6Zz9fsGeD
 dCLwS8I0NiVN15sMs3IRk/Yi+Fg8Ry6DoSwT4il+YAv/c1Q7uiUcAe+WqYCr3jEwwfGIUlnA7Ou
 GLc8He49T2n/ahNTMMlAo+Vz0mMYY4AVPWFYsneiOdhHwgzhKxbNjXghyKBxfBBfaToRzSkkluy
 wQApXV0IkEYXz+rLEhzSbxU7oZYCGVfKzMnsgFGprjwoFWfS/MSoB7lnEP0bpynGcGVcWglBnrH
 GMmcVO4aJaaxq4gnOOh7jwxoJ8lGMyEW+LySnCwjtpRegq7DwCNPVutnIMpA3FKlgunAOB88+dw
 7I3rdwHbdE1KquNCz7A36QTIN0i6k3NtMMLcGLtvGqD7UmFb08H87IfPyspJbob0FHZIjnK55jV
 +u+Pmb/hsv29i3xQvzw==
X-Authority-Analysis: v=2.4 cv=BNwmP1QG c=1 sm=1 tr=0 ts=6b112f93 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x4eqshVgHu-cdnggieHk:22 a=VwQbUJbxAAAA:8
 a=9Dgy9lkZ-QtiWBfH0uoA:9 a=QEXdDO2ut3YA:10



On Thu, Dec 3, 2026 12:55:20AM -0800, Michael S. Tsirkin wrote:
> On Sun, Nov 22, 2026 at 09:19:07PM +0800, YanXin Li via B4 Relay wrote:
>> From: YanXin Li <fadouse@pm.me>
>>
>> vhost_add_used_n_in_order() plays the batch of used-ring writes back a
>> second time for dirty logging.  Commit e244725e86be ("vhost: fix used
>> ring index wrap in vhost_add_used_n_in_order") masked the index in the
>> descriptor-publishing loop.  The dirty-logging loop introduced by
>> bfcde6b64769 still uses the single-subtraction form
>>
>>     next = start + nheads[i];
>>     if (next >= vq->num)
>>         next -= vq->num;
>>
>> If the guest refills the available ring while get_rx_bufs() collects
>> one mergeable-RX packet, that packet can consume more heads than
>> vq->num.  get_rx_bufs() permits up to UIO_MAXIOV = 1024 descriptor
>> chains in one call, so a single subtraction is not enough.  For
>> vq->num = 32, last_used_idx = 0 and nheads[0] = 64, next becomes
>> 64 - 32 = 32, which is still equal to vq->num and out of bounds.  The
>> next iteration then logs
>>
>>     used = vq->used->ring + 32;
>>     log_used(vq, 4 + 32 * 8, 8);
>>
>> which starts past the end of the 260-byte ring body (4 + 32 * 8).
>> For a used ring placed inside page 7 at guest address 0x7ef8 (so the
>> entire 262-byte ring occupies [0x7ef8, 0x7ffe) and
>> vq_log_used_access_ok() validates only log_base[0]), log_used()
>> marks [0x7ffc, 0x8004) as dirty.  log_write() then sets a bit in
>> log_base[1] for page 8, past the single validated byte.  On a
>> vhost-net RX queue configured with VIRTIO_F_IN_ORDER,
>> VIRTIO_NET_F_MRG_RXBUF,
>> VHOST_F_LOG_ALL, VHOST_VRING_F_LOG, vq->num = 32, and
>> log_guest_addr = 0x7ef8, delivering one 8 KiB frame consuming 64
>> mergeable buffers followed by one 1-buffer frame in the same
>> count = 2 flush writes
>>
>>     log_base[1] = 0x01
>>
>> where log_base[0] = 0x80 is the only byte the kernel was entitled to
>> touch.  A guest attached to a vhost-net backend with dirty-page
>> logging enabled (for example during live migration) and a small RX
>> ring can therefore corrupt dirty-log bitmap memory that the VMM owns
>> outside the region registered for this ring.
>>
>> Wrap the logging loop index the same way the first loop does:
>>
>>     next = (start + nheads[i]) & (vq->num - 1);
>>
>> vhost_vring_set_num() already enforces that vq->num is a nonzero
>> power of two, so this is well defined for every accepted ring size.
>> The coalescing invariant is preserved: if a run is not flushed,
>> next == start + 1.  When start == vq->num - 1, start + 1 == vq->num,
>> whereas the masked next is always less than vq->num.  The run is
>> therefore flushed before the cursor wraps.
>> With this change the same vhost-net configuration publishes
>> used->idx = 65 and confines the dirty log to log_base[0] = 0x80,
>> leaving log_base[1] = 0x00.  The mask keeps next in [0, vq->num) for
>> every accepted power-of-two ring size.  As a bounded cross-check of
>> the index arithmetic, a Z3 model over ring sizes {1, 2, 4, 8, 16, 32}
>> and buffer counts in [1, 64] finds an out-of-range result for the old
>> subtraction (vq->num = 16, start = 15, nheads = 17) and none for the
>> mask within those bounds.
>>
>> Runtime verification and fix validation were performed in an x86-64
>> QEMU/KVM guest running mainline after v7.4-rc3, with Generic KASAN,
>> UBSAN, lockdep, and DEBUG_OBJECTS.
>>
>> Fixes: bfcde6b64769 ("vhost: fix dirty logging for in-order used ring entries")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: YanXin Li <fadouse@pm.me>
> 
> 
> vhost: reject used ring batches larger than the ring
> 
> 
> is in stable now, and seems to be the most comprehensive way to address
> this class of issues.
> 
You meant mainline tree instead of stable?

Thank you very much!

Dongli Zhang
