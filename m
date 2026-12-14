Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797241888;
	b=nsbTwuNvrBcS352AuHPBi/qiRTB3IZKtc8ybv4j7jDafN17KOwzQLRrA9MlKWc0kOipO
	 BPsqGr2jIoHSLXgqxORsOKrF//ggCHwx+WiCrjyGng0hrhjh00EpLZqibtZGimKlnAlqZ
	 vRmxMWNxcVFReRob4fBQZTsR6ryvJcQL9BChUN4f/S/0oFhcgjZwoXoCDY0NamsBayZIu
	 3PzdaoM8iy2WLAp+aYW+ndWUMR33YxbfrHDNd79a1/1Hc2ieS6nEjJXXOSP75s2NFC95U
	 jnZb4mvjv8TpgViVGI9MD/SxjnxFWAKUt6QBW1tscDng4DZzB/H2ez96i6UEOT0aNqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241888;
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
	bh=mnXNWR/08qtWB0eQIUaWH9GHVOQgCFX2uEwoovFZqfo=;
	b=HBZNpL0A3HzINyDUjm223AEnjvMUO2OgV4YIMaOn5/YFKU4lndf4LnMCfRe22d+m3ASB
	 BYBAY1PzMPkS605iy4+MZLkQl2C5jppNT96H3qHs5acTM0qZbCbdY6Q05cS9xWsK8PXLi
	 IAp7yIgjzerPyRlAkqG48aEuglzMl7yEdT0bJun15kS8GKdgAWcySnZ5PoTDS0Ut/pDis
	 w8OqHy3ZUl41cDjXhY3D4ubH5VL++u3NaHOBhiKKa2q9Z2t31b80TVpmHe8AZxw9ahYK6
	 cVxcZRXCl6rqoT6WZEK0SaReCgObJv7qi08upEDu5KqUSTVj7jaDTliVQx9Pcv6TV+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=l3dbeLV6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.6
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010006.outbound.protection.outlook.com [52.103.43.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7910C606A329
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 09:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7910C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=l3dbeLV6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YQZUXu6Men5pGdqLgq1b01voQYmszOpwhEHMMmYnp/eJFvg9TcnrtsZPfFH8wOszhI8YHMNfGG8oYWCVSUE2p2Z5ATl04WVAafOJuuvfZ95y82ilzTjFIC8r/mQk/3jCaSoodyliylkwmxfQwtw0VKTzgN53OQl1tm4ppUFxUYDfIpD58xocxJ7TMzRXb5fNZKQXz/fj4BRYhgJAy4QzXAxsREDSFixBAxXmHBn51GnRCx/sAwVRAfr7muu8gMLnEY/1UIbWxjtOCLRJcRoEBhbyEpI8sCpCSvgPm542sGLRh9oYF4ADdCCqaQQgSwfVL+jve1/Nk77Fd9Xb/u3pQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mnXNWR/08qtWB0eQIUaWH9GHVOQgCFX2uEwoovFZqfo=;
 b=R3n4+bGhD3B6bYnoMDvGojEBDD+bn3KQzUvE0Qd3IN3DSqQ1FDr/JDvyjNmdYwOBPim9Z00IVlrE7vr3rDlSa9vwS5wsKIoVjZE6NNg5VnZK+Z2DZuP5kX7ijBrID26Z+fzfQpDT2ny6aA+w5DoOv7HIwN+DO56qkhtF6Ar7FY4mSDp9O3grPW94ZuaLYA8ItXOGCFLCIqbGv2WlFGSro7iB9GCjur4rcLuHHR2thzIYp7SiHssMOluXbbjb2GaMhWMFzfyLsoGc2L1wTx4hIuKfuXtl79Z8Kwuv2Vp5QUGdnF3Lb+M/duwSLhYXYl6M+HG9IPjEZeBV1DHZOx6ZmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mnXNWR/08qtWB0eQIUaWH9GHVOQgCFX2uEwoovFZqfo=;
 b=l3dbeLV6ed6NTXYaYpOzf0BobQSG3Y6tT2/7oeqjMz3eQBYDJtHwdaZrtKNKHSV5WEhV03QPopNS6eEechkfhLOTv7nKJvdurVyyZGt1RrqKQCmBrCtP9vb3fihXTxNIfsse9G0mZcpgPKW51GHxnRLs+tyUIzjvRFPZeeKMV0I/eiIDEIJo73APU04lNrYVaxp+NQfiTN4YAmm+vvhWHPDNr42jSHKeicbJfz9tadu8Hdzqyb4PJyQDJWAw48dVlvDe+aJghiwaCaTRO2xib7RozSzaPqScWm/OalXn8Ci/9tEUY4+ZJT3cgT2I5B2U8Px64u5LWXJwlXQWmyqqzA==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TY4PR01MB17125.jpnprd01.prod.outlook.com (2603:1096:405:368::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 09:51:23 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 09:51:23 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH] gpio: virtio: use the virtqueue passed to the event callback
Message-ID:
 <OS3PR01MB10251B2CB4EC9FE72F8BA62F7E7502@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <oss.patchbox@gmail.com>
Cc: <info@metux.net>, <vireshk@kernel.org>, 
	<linusw@kernel.org>, <brgl@kernel.org>, 
	<linux-gpio@vger.kernel.org>, <virtualization@lists.linux.dev>, 
	<linux-kernel@vger.kernel.org>, <viresh.kumar@linaro.org>
In-Reply-To: <20261213063656.1523948-2-oss.patchbox@gmail.com>
References: <20261213063656.1523948-2-oss.patchbox@gmail.com>
Date: Mon, 14 Dec 2026 09:51:17 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TP0P295CA0003.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:2::9)
 To OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <0519f31e-5441-49bf-a6e3-b4a7aef56133@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TY4PR01MB17125:EE_
X-MS-Office365-Filtering-Correlation-Id: 8acada5c-727d-4835-8553-08df59c7cf34
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|24021099003|6090799003|23021999003|55001999006|15080799012|5072599009|24121999003|25031999004|22091999003|25010399006|8022599003|8060799015|19110799012|3412199025|440099028|19061999003|3071699003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?RlpaR3BMSFFUZFduM0lmMVZEdmxiNEd3czI0ZGwzdEw2MW5KZ3pJQkFkaU9Y?=
 =?utf-8?B?MG82dys2WHZwRHVlWXBKUXZTTjV0ZTJ3NG8zaHh2SmthNE9GMTc2ZVE3NlFo?=
 =?utf-8?B?OS9IWXVjcXh2aDVMOG53VUZabWlSVjl3VEdGZFJLbDFmT1dxM0xwZDdDWVhu?=
 =?utf-8?B?ellNeS9BVGJqUWFmV3pKOFlSd09Oemo3Um5oNGsxMjZ5aEhwYmxkY1lpYnBI?=
 =?utf-8?B?UThOL3YzaW8xZEJHMU10V05uQXpGYS9hcUVMVHRIaGN2bVpwRjk0MUx4OEp6?=
 =?utf-8?B?d3NYVlBLS2Vvd1RxVGNLZnFpYmQxZDRsbFUwNWJRRExTZHZsdmtGRGdzcURo?=
 =?utf-8?B?d052ektQV1FQZTVENjZVU0hSUDREejlDdWJJakhlOXZqUmE3SGx1K0ZFUkNF?=
 =?utf-8?B?Nkw3NDN0N0ljSExmbllKVVlYNThZZkJydEF0cnNzdncxSUtoSm0yakFVTE8y?=
 =?utf-8?B?T2RPZTdjZVgzZmNXWHdQaEkvM01wSUpMdWZNd2FUN2xlL1oreEdGRW9va0dz?=
 =?utf-8?B?alNWdlh5b1I1SE9nZ3BUTTlkN0lEajJEcFRVc1BEVWtqL0FnckN5emM3MjBj?=
 =?utf-8?B?djhjZS9RV05FNkZHbHNWd0lqWEIzc3lMalI5U2ZzODJaZndRRE9QaUVOVmlt?=
 =?utf-8?B?eit4a3lGZGw4WVRodU4xVUYycU15TzZSWnVsRkhnSHpubzgwcWs1dmlzUkZr?=
 =?utf-8?B?TmJ0NXZ5Ull6R21DT0lNa0xqa2d6SW90QkNYTytRNld4RGJJSzBuMGRaNWtC?=
 =?utf-8?B?OER2RmVOaW0yZlZPb08yci9HbWkwWjJ3bkhIaHRGVUwyZkVXVWhtOWRtU1h5?=
 =?utf-8?B?NkRYblpkSUVrSGV2bFZielFFaVh1M21Na2YyMnJuaUpYS1NhT0lBUjZuUWVr?=
 =?utf-8?B?SlFmaEIrbWpZSnVYRE5ONjVEYnNXZ0xqL1Ayb0s1d1FOLzdxcDhmc0VxQkFB?=
 =?utf-8?B?S3BMcTdWaEE1aHdsVUQ4WUxRREsyRW5qOUFIRFJ1Z0ZpamFrdlBOTWJCZVhT?=
 =?utf-8?B?ZjMwb3o4cHF4ZWRIRjNLUlA2T3MzWlhXeHRVNmFGWnNHZVdkOTEyZnlTTUMz?=
 =?utf-8?B?VDh3OGMxREhIU2lXRS9LRG82eE9Cd3VGa2hBSUNLajRPdnZHbXBvTlkzUnlk?=
 =?utf-8?B?cmpiMEFkRFk0UlRrSmN4NlBOajByQzRnWmpYRTJFQnFJdkZ4eFQwUUNOVWhw?=
 =?utf-8?B?TTB1eVBKcGlWVGNuRmhRZHIwRDVady9iRW40cEVnU2ROdkwwK3d6WFRPTG1X?=
 =?utf-8?B?ekgzM0F0VU52UjRwd3VsQWdibW02RjZta3ZGZ25aZzJjYnBYR0duaUYvemFl?=
 =?utf-8?B?bUg1MVpEck82R29Sd0F0OEpiVUJQRzlTZ3RCemw1Tnl3L2tReTV1QnQ3ZmVh?=
 =?utf-8?B?QW41SnNrUGRvVSs1UjdkaDNHNDd4WEVyMzc5ZVlWYUpyanJ6SWVsOU9YMHpj?=
 =?utf-8?B?am9qZThGTTNjUHBGc3ZyNzZiYm5iLytYR0VWbjVqY3p4Uy9GUUdTOHFPaHow?=
 =?utf-8?B?Ky9aekVKbTVZTml1Y3N6N0Fja21WUUVTNG1ReEJGZlNxd3FOQWE0WmxMV1ZS?=
 =?utf-8?B?cWliUT09?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N0RKUElLdmY5d3FBNGlnalJwOVdXUTdKUGhhdzFFaXVCSXFaOU9seEVBVXU2?=
 =?utf-8?B?djB5azRydDc0QWprdnUyTDB2d0FxZzEzZkVzNmFocnJ1YjBHVTBSdDA5aGtI?=
 =?utf-8?B?eitDc1hFUDkvU3JuaWZLTG90YnNsRi8xbjBIU1BOd1N6UDNEWTZVNnd6dHBV?=
 =?utf-8?B?WEcxZmRpMmp2bE03L3k1VjFqT2o0b1V5UmlJTkNNeGY0TG81UHNWbjZvWWJy?=
 =?utf-8?B?OEdqdjN3bW56ZHErQUdhdVZKVUZlclB4elZuV0owVUZUcytnSkxNRTF3Umw0?=
 =?utf-8?B?UER2OW92NTJ4a2FiK0laeS9kQ2dTTGlvSW9MYmhYT1VQNlpmRlFjYnQvcjN4?=
 =?utf-8?B?RnJuWXNUMDNqUG9aZFliRkdGNmtCZlM1bHJJK0N4QWNUblNDNFNEY0huYWZO?=
 =?utf-8?B?RnFpcUU4QnN5SS9mVjEvR1BKbFdMNTNHb3ErWXl6UjhNVGpPbmNlNGlvTWph?=
 =?utf-8?B?NXo4SFhQRDhRaDc0U3hYcE5wZG1yL2dVcnMyR1pSWnJuc2lDRWg5ajJ3OGZs?=
 =?utf-8?B?SnZUdGNlN2orcHRrdVNlK3JDREZjWTgvVWJzdTlCLzMrRFk1SnR5VXZyMTJO?=
 =?utf-8?B?RnJCRnN0RkZhVmFOeHMrUStGVFhiQ3o5a2QxVmFneElONG9yTTRVRTNzS2hx?=
 =?utf-8?B?WHdsV1dRUkFlNDU4SmszSVI5QzdRby94MmJGZURNek5GVXR5SjlJdDNnRjJS?=
 =?utf-8?B?VkhQYWJhaHU2bkQ5ZU40WUg5Nm5YM2ZzYTVNOFpYYmRRR2MvRFlDeUowMUN0?=
 =?utf-8?B?bFlPUk5lN1ErYjVqdXh5UnZ5MWNVSEp5K2dYZXk4TVk0U2JrcmF6VHFJcFhh?=
 =?utf-8?B?MWZMUzhUR3hMdmM0NTFtR2RjMjZHMmFDT1R0YnljMHlMWTdoV2RrSGNkb0Fa?=
 =?utf-8?B?UHZOVlhOLzg3WEhPRUswUFppU2Ewc3Q3SEluYjF3WEI0TFMwNk5xUUt1SGVy?=
 =?utf-8?B?NnhzZnZZWmg4NWxwSGl5Y3NFSjA3d2pjaTVhcTM1WW02NlA2ZEc4aEhKb0tY?=
 =?utf-8?B?MEdaa1E0WHNvNGlnVmN2Nm1kamhWSVZEbkNqcDNDc1hjUXlldW5IL0dQSkpZ?=
 =?utf-8?B?VDVzSGEvd3I1YVovNldFVFMvUDN0SnNON2p4enFuc3lBQmhWZ2Q1bW9TZkNK?=
 =?utf-8?B?d2twTmd5MU9xZytMc2ZsbVNhUGtuTVozdkdJT3ZQN0g3aEk3S2RyZE1PQXRv?=
 =?utf-8?B?UTNQeVhubGtyQXVleGZ4RXhBRkl4Z3BuRFh5azlxN3ZKQjBGS0FnMi9Xajli?=
 =?utf-8?B?b21xYjMyUkpEUktlRks1S0ZJMnVWVzJPQW8wK1pNTlk3YXJXek9MZkRPQm9M?=
 =?utf-8?B?Z3o5K1NFQ0RIOWpUYUx0RWI0bW1zN0xRb2MwWVlUSVNBNFdPamM4dHJGc2I1?=
 =?utf-8?B?N2FhNlI5bHVUVkNuVmRQVXpGbTRjTGFlalFuOFFOdmIvTXllTmdtYyt1NUdu?=
 =?utf-8?B?VHhzT0FWcVoxUTE3L0ZxdFhWdGxPU3FMRFp1Sk1UN2l3L3ZWTEo4ZkxpUmJ1?=
 =?utf-8?B?TXdpb1ROWk5iL2dKd0FLZTJGNHA0bTFVTWpwdUxWdmVTb2lPbkcvcmFneFRu?=
 =?utf-8?B?d1p5cDBZWDJ4WEdQNHpWNXo2RjhGdDIxcWJOZkVweGFMQkJ4SmYvSWhjTitC?=
 =?utf-8?B?aW5USlJOSUkwRnQwVWRrNmQrUjlpOGtnZUZ4S0FCQktYWCtjNVc1cEhNOGFi?=
 =?utf-8?B?YmNOaGhqdk1tSUVyTjZlT25HcEliT3JjUGFXd0lBQW9sLzdRT1RCQVVTTktT?=
 =?utf-8?B?WGlqdlhHZndWc29EVmNPMzVNanJkdXd3c0lGL3lsZEI5T2pqUXFad3RFYkl0?=
 =?utf-8?B?RTNyZ3B5blFWRkhPSXlPQ1R5RHZIaEhYZnd4aEZKanhPMHhTK1kvZHM2WXcv?=
 =?utf-8?B?aXhUc2dsM3Nua3hMckpMd0Mwd1gyUkdKZnM1SFV1SjFkUmc9PQ==?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 8acada5c-727d-4835-8553-08df59c7cf34
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:51:23.1912
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB17125

> virtio_gpio_event_vq() takes the virtqueue from vgpio->event_vq, which
> virtio_gpio_alloc_vqs() sets only after virtio_find_vqs() returns, while
> vdev->priv is already set.  A device that sends a used notification that
> early (the spec forbids it before DRIVER_OK) makes the callback pass NULL
> to virtqueue_get_buf() and crash the guest.
>
> Use the virtqueue the callback is given, as virtio_gpio_request_vq() does=
.
>
> Fixes: eff5cdd745a6 ("gpio: virtio: Add IRQ support")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> ---
> An LLM helped me write and run this reproduction test.
>
> Compile-tested only (W=3D1). QEMU has no virtio-gpio device of its own, a=
nd
> with vhost-user-gpio the backend gets the rings only at DRIVER_OK, after
> this window. The same problem in virtio-rng and 9p crashed the guest when
> a test-only QEMU change sent a used notification before DRIVER_OK.
>
>  drivers/gpio/gpio-virtio.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/gpio/gpio-virtio.c b/drivers/gpio/gpio-virtio.c
> index 759d5cd0f62a..7a6b8f89d78f 100644
> --- a/drivers/gpio/gpio-virtio.c
> +++ b/drivers/gpio/gpio-virtio.c
> @@ -400,7 +400,7 @@ static void virtio_gpio_event_vq(struct virtqueue *vq=
)
>  	unsigned int len;
>=20
>  	while (true) {
> -		irq_line =3D virtqueue_get_buf(vgpio->event_vq, &len);
> +		irq_line =3D virtqueue_get_buf(vq, &len);
This patch contains only one actual line of modification.

Why does it depend on the first three patches?
>  		if (!irq_line)
>  			break;
>=20
>
> base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
> prerequisite-patch-id: 640a8ecb80e9f0b97e932e872245fe9c16bbfc40
> prerequisite-patch-id: 016f14204e4b6b3f4aaa0d3f4085e271ad7c133d
> prerequisite-patch-id: 139db41572727219f1a4125ee6e454da0865b04a
> --
> 2.56.1
>
>
