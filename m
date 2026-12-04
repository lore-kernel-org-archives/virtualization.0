Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796400565;
	b=1PVninWUY4YB+lKASV63n/jDfH+zPwyKtFRJYBNa/PKSqgSKkbIDLWcyWy+y5XxAhUzG
	 nVIYu3ESSrKY+ArSjzkE2BHcI4H3aKEn0A/lDBCvPysajDj+NsGtM4Z3V2gBRO6BejbdX
	 gqzq0v73FYFQ4XZQ+i4rwElyAs9zuEy1PYXwTutLU980vPUxxB5D2s5ZHc2jqybhbvYCw
	 LegCGqizvbx0ljxl86gdT9Ni3HPgtVNeWVeXgvXda0ZFUxFjai0JrzcqMtvYzzB9uxVm7
	 ict0qX6+cDXDaErw0dssdNbRM/pmrf076lu6S7MK3fYCUF18asYLhYmSM2TobiBfORA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400565;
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
	bh=YiJMkaM6UExiopMfZKidL2Dj8rJZZ7XVdzgKB8atN/k=;
	b=MWxm9vSVpb/HPv3oMB0V7bZ7oiCpDwk5tHUtJdQPBqtJ7k8swvvnKmaSCRfv9w++Sd4f
	 E8EXUbJ4gdLeQ32BT9sAEr+DPLOOjbcikWJf9hvBMlU5zf/vvIrYPgJNqu856UcPCY0Y4
	 kpQxWivpIRYE3UHzJy2OMHj1AQbz4w6bYLbUtx6t8TOYIiPPsl5LkDuuDrExIfi06/9CW
	 XrXZ6nrEAa7o8h4GgJxsZIYuzuSniX3/d9svHFFavWJHuiENDuJh6VzKI7LZD2umGx3Jt
	 2PXrQWox0+ZxrL64SL52sSmW+Vne10nXgkPqWWSRbSTKulnJI7f1lokUMSDqdrJ88TQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=HUdQ0xjs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.30
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011030.outbound.protection.outlook.com [52.103.66.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432F4606A335
	for <virtualization@lists.linux.dev>; Fri,  4 Dec 2026 16:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 432F4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=HUdQ0xjs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xgVOv3slHGpdRLaVpofHha5bDClQvX6yTZrhkisNtT/tVMKTFJLB90pvfcNhktO1GZVH0F6wUCaJ+uxacS4iZaBLRjsJw3e5Ky9aMUYD3G0FOnwkhmfxKPgIiyw3sLWkw2pYUQXwyGLgN/Iw+JNvJdYGldXIJxiq2OpqrbOhhEekKu7rxA0X/vxOrI/hX8uGWZowb2MhQdViMV+HR8GLPy2pHQs+XerdVCoSUsFEo+9k8ImUJG6T5Qgc6peV034/EgoU/QNiibIUXi3YV8XkhmxibhBV8vQqyTFyvD51ODqUlatGrZICm2oEDuX1OnVOx9qlCcImROdzu0jl7qAvpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YiJMkaM6UExiopMfZKidL2Dj8rJZZ7XVdzgKB8atN/k=;
 b=WwSJRxJ96+DdVs63Us9bj1DB5kcYGGBzhBki+AT+IUHEefi0LFfhJbriBNMymMbCbys2SQBPFxw1lNheIG/fzmnV96byhMs2t9j3i73SEcCO/KNDG6HFmAfoZ1yej8Zqob0/y7aGL3VwVo0nX8AIOPOBlTX020+jYkb1Wk6cv23qlRoj6H8I35uCSliT5+tXrLRo/1v6zD945ucWtD6CR3963IR4iw74jkejrpvtk8l9c6LG/8kSwr7R1uVWAnbC6WSeUpDOl73rBMUYO6QoycfkolOtpozaQ3KAKtFp250rNQUzNfaVnWRKRvqZ/7PxkGsKr8/7F1h+y6W1TPesBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YiJMkaM6UExiopMfZKidL2Dj8rJZZ7XVdzgKB8atN/k=;
 b=HUdQ0xjsiHuPw5lBRCMKn88lsyQTldq2IbBwaqaoG2ahmvgGzOdhhEaBzzp9jXfc+okKK1ssXO46hUq6rlmSWB8jACDgsa91SJPREEi63hVNygWAD1l20UnHM/bgMOiWZyH7y/BfUXJ6g0bAk1pcLOnsSeCQIo45up64xOM8KLSX67O2ouHbaUodSi0tLEJmYEEVyiw81vzZnTMegSfRKJp2rNFtRWf+yVzP4dcDHOFZVRt52hrVLMHgyWhq2xbQ6tIE+y3QmakgMa+2T4aP/v+ODzBimzo4Hos9QvCAuQmjqylKuZ96ctLg3+7T85FRfTDjEabahPMHqzv5QSv7sA==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OS9PR01MB17305.jpnprd01.prod.outlook.com (2603:1096:604:44c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 16:09:20 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 16:09:20 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH_v2]_vhost=5Ftask:_avoid_hanging_in_vhos?=
	=?us-ascii?Q?t=5Ftask=5Fstop()_when_worker_is_frozen?=
Message-ID:
 <OS3PR01MB1025157EC9E47147A430CDC53E74A2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Prabhakar Reddy K" <k.prabhakarr84@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	"Jason Wang" <jasowang@gmail.com>, "=?utf-8?Q?Eugenio_P=C3=A9rez?="
	<eperezma@redhat.com>, 
	<virtualization@lists.linux.dev>, <kvm@vger.kernel.org>
In-Reply-To: <20261203162142.787153-1-K.Prabhakarr84@gmail.com>
References: <20261203162142.787153-1-K.Prabhakarr84@gmail.com>
Date: Fri, 4 Dec 2026 16:09:16 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TP0P295CA0006.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:2::6)
 To OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <c0410769-b609-44bc-9574-9601de14caae@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OS9PR01MB17305:EE_
X-MS-Office365-Filtering-Correlation-Id: 89228584-f6ac-45cb-b5cd-08df5220f420
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|15080799012|24121999003|22091999003|25031999004|55001999006|24021099003|25010399006|19110799012|8060799015|41001999006|5072599009|6090799003|51005399006|40105399003|3412199025|440099028;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?THpOZUd0R1RQTTRGN2dQNEJ5Y3NnZFI4YVVOdUNGcUZCZWhpeVE4bXRmb002?=
 =?utf-8?B?S3drL3FyeTNXMi9SQkpwbG5tY3g5MzB6bjBGM1NXa0djbG8zdFBNNW1mTWQ2?=
 =?utf-8?B?aGI2aGFLUjVNUElYeXVkeFFHVStxTDNZa1BwWUlmL0VoMGZjTk9xL04vY1o3?=
 =?utf-8?B?QjhZMEhPSzg2d01VSXlQMFB5blBlMVlLOHdLaGdEbE1mWWZYVmVLdDlZeFRh?=
 =?utf-8?B?RFhvSEExRkg3L1hjeTZ0TGlmdkVLUklXVTV3VDFuN1lrV0JOMnhjcXN4clpI?=
 =?utf-8?B?bXIxbzBIMGZTejZlT25Hb2FjQWJ4T1JjTlBWZVoyZ2tWL2xWTDFoSnZRQ2Zx?=
 =?utf-8?B?akRVOGM4ZTlBb0trWGRpbkhlYUdtcDUwMUg5bXU4cUwvS2phVnRNMmdET3dL?=
 =?utf-8?B?K0FGdTRBdnFtOEpOV0ppSThTTzhISnVaY3YyTWc2dGhyVTM4Njk5dzlEMjJj?=
 =?utf-8?B?Q2xWYW54WTFaUS9KRjV4VElLRlpxbHEwaHFndTRqWksvMXlHblRycU0rd0NP?=
 =?utf-8?B?RGtnTDdqNUdvTWRobjNJWjBvejc4MHFIdG92Y200VmQ0VzBiVElUQ1g4dU96?=
 =?utf-8?B?SUg0M3h0WENoRGR3R1BuRmo4YkxCdmpLb1lwNWo0SEViM2xTWlRIRXd3QUlw?=
 =?utf-8?B?WmRnRklSclI4UUUvY0VxcUNCeU5lOStXY2VJdWFGc1JKYlFPSzBYSjJwbDFr?=
 =?utf-8?B?cGFnMUp1TllDanBtckpQM1Z0WlVoU2I0Vm5kVHRkRzBubWdWZTdkOFNwVlUv?=
 =?utf-8?B?d2Fxci8wZWtiQ3RqNHVvcHAzbkJVQ1g3NG1rU3RMWXFxNzJQOWFMUFB1aU9x?=
 =?utf-8?B?Y2sreFRlRnFZSy9ETXVCdlNITnR3clB5SnY2U28wdzlNUjVyZ01SZHh4ZDlv?=
 =?utf-8?B?SThESnJkaEJaeDBRYXlOdE9IV215RDdwTmEya3hUSmRqbUhZZW9WTWNveEc0?=
 =?utf-8?B?N1NDM3VWcTdMMW9zODV4dmdTMVhlUTVWam01YldvMjlsb0JyRnNJYlI3dXBL?=
 =?utf-8?B?Ymw3ekJHZkhiOVVnbmx3cTRsZnh3K3dpQkZ0V3JzNVFZNkZmVi9PeUY4MDFk?=
 =?utf-8?B?eGY2MndaQlNZZzNib0ZrVGgzdUxPNlN2UU95RUwyQ3FEVWd5KzYzOTk5YUNk?=
 =?utf-8?B?bzE2aW1qb2ZMRWdDTzBNOWtHU0dBekEzZ1JOcE9GMDJveDJqWTAyL0NWYUsr?=
 =?utf-8?B?UFZtcU1MSElRNENLVW5iNHA3Wk8wT1lBSm1lbmFBMVorUzRmbWRxN09DclI2?=
 =?utf-8?B?R3pLbVlOalVRdk52YkYvcUtsWWpkV0FhVTgwT1FHb0RFekp3YUJsUm5hVU8y?=
 =?utf-8?B?T2ErL0xTVHdVUktNMXRqRWVuWTFramc5c2dFRjMzWXlrMzE4aS9odUlIdTY3?=
 =?utf-8?B?UTMvcE5ZSjdubDUwTXYvT2hPNXJZQ3FpYktydjFvVDBOcW1INzVIMVNXOHYx?=
 =?utf-8?B?dU1TN1JRYXNUeHN4d0dNWTZEY2hFcHNBTGtpcW9mM1c2YTFKUHlkZzJPNGJa?=
 =?utf-8?Q?zIvSb0x79u+la3bORMwMr0ic3AI?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VjhsS3RwZ09ESTUrL3FMY05jMDRiNEd1MlpFc1F0Q2hxeTJUVWV4aVNZZVBC?=
 =?utf-8?B?dGNzUnlrdVJ4Q0lKNmV5LzRmY1RNMXZqckV1TEtabmYyZHloM0VGSms3eHZB?=
 =?utf-8?B?UVg0MlpkS2k0a0t0eitEbFJ0cXBEZ3o2SEdzbmJBVGNqRTRUUEdDYm03c09h?=
 =?utf-8?B?czJvK0l4c1pxdlBNWkxjU29LZGVYN2x5dnIxMGlCc3A4YnRCUElqejJzbEJV?=
 =?utf-8?B?eG9HUkVyK2lJcnVMSG1KSG1BWkVwRVMyVGlQQmNDT3F1MWNiVmxjdGRPUGU1?=
 =?utf-8?B?R25LUEtxYkE5UU1Qanh6bXRWMUhIdWxISG50WEdvZEZyWmt0eXk1R1hqRHNX?=
 =?utf-8?B?WXZjSDh1TE10bmZSWnA1ZXlRRS81LzYzTjY1dktlMUZ5aUhydlF1MnNISkFF?=
 =?utf-8?B?VlZqSmR5NUVIZGJ0Z1ZoUm0xcGh4Y28ySjBqTTBvdkVNNXNmR3pXVHhLWW8x?=
 =?utf-8?B?NWdxRmRqQ3hxS1ZxWVY0VHErRkFXZXZDOUFZSzB6ZVg2Qy9zL0ZRMmxiNGZv?=
 =?utf-8?B?Q0N4bVdZV2pSdy9rZVJ0Q0lZRWd5eC9DSGwwM213eGxjSFhrZ1phNXRLOHUz?=
 =?utf-8?B?SzZLcVliblBmdjJpZ3UzQ2xqdk9kUlRRUC9GRjUrU0NTaE9PWlB5YnN3K3lv?=
 =?utf-8?B?aWFjZVVMY2VoVmNDWThUL1FtNlBuSTZkZyt0Wi9tVEtVQkQwd3RyeU9DdEov?=
 =?utf-8?B?OU8vbnh5TFdyY3ZRcHIzajdjZXdYUnZObXdUZGdyZTRpUVU3c2dWMWltK2RJ?=
 =?utf-8?B?VGQ5Qmp2NVV5OUp5bTR1eFJkUlhUZkp3dU55cDMyYnpuWGo4YzhabE5NMUQw?=
 =?utf-8?B?dGlHMDZZTTh0QnVIdS90eFpxM09IMUNjdTdLK2dBcHFaM0dhamtZNlV3MGIw?=
 =?utf-8?B?eTdKVGdQOXIyUUc3QUJHem1BRkllSk9ITDFwaGJRQW0vYnkyakVqNGZDWllm?=
 =?utf-8?B?anZYWUVlbnlSaXBsRkwrTGVqd3B5VDRkYUxBQnZ2QXdwSk4rNGJKKzlkVkNs?=
 =?utf-8?B?MmtTd0VCSnBRL09mTXRHRXpUUEQ5emFPOWRXUlJSUitKR1VDcUp3Y2hOaXAv?=
 =?utf-8?B?Q3RybFlEWlVNSzVrbzFqYUMzRCs0ZlpFOEp6SWtqM0htNm45bDFsTUNSZndt?=
 =?utf-8?B?YUloQVdyOHFkMEd1RXpya1MvQVlyWHlwclUvekZGdXRXVWZXMEVYQzA5bmR5?=
 =?utf-8?B?bkRIYm9KbkcwWWNkci9LaGxzUll5TlFYdWQydnVkalRYRXJrYlVoZm1jUXUw?=
 =?utf-8?B?WFEzZHhGZ09qa29ROFFTZVFrL1pqVUltcUZkS1lOVjBrd0hYQU9vZnhERS92?=
 =?utf-8?B?amxiVyszSy81ZkI4NnpIZXJMMDVDd0cwWlN2M2xLUXpwUFhSQ2JtamVyTTBK?=
 =?utf-8?B?QUYxTWhVSHBldDVmNGgyeFJkRXRDNFUxZElvQlhxYTJJOHhDc3BMRFJBaXVi?=
 =?utf-8?B?MWdEZWJLV1AwQ2hQYmxhR05YMFIxbStWQXExMENKVnFLNFJTLzlLSzJNOE91?=
 =?utf-8?B?NXBzME1UKzZjSFlBL3ZWczFVYUJkRk1pbER3YVR6VWdEd2dwQ1U5SFBIb01a?=
 =?utf-8?B?Tmw3TENLRzl1ZFovREtEMUJ1U0YxbEkvYlZCSE1oWE5kUGpkRFJTVEtQWjV2?=
 =?utf-8?B?QnVScnEwOEtvb3ZyQzNVUkhGVGJ3aGRSc1FCN0lMTy81L1l0cnlYTTVBUWU4?=
 =?utf-8?B?bnVkUVY1VFpMM0ExaHpaM2FxRXNIMGt2dnhFTkphN0dva291V0EvMzRjU1kv?=
 =?utf-8?B?ZXlUT0RDZDhhNDRxQkxLRE1lYW5jb1djZjlhTm8vc1U0Z3dQcDdjaVl5S3hq?=
 =?utf-8?B?NE9tUnJZNG5yT2VqRWVxZXMzd0xITklySUxtaW5SeHZOb1JjOG9NSWwwdU93?=
 =?utf-8?B?SGtZNWlVQ2J1UXZtbHlxZ1Q5d1ZacGdiQyt2VHBVT3o1amc9PQ==?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 89228584-f6ac-45cb-b5cd-08df5220f420
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:09:20.0384
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB17305

On Thu, Dec 03, 2026 at 09:51:42PM +0530, Prabhakar Reddy K wrote:
[...]
>  void vhost_task_stop(struct vhost_task *vtsk)
>  {
> +	bool in_signal =3D false;
> +
>  	mutex_lock(&vtsk->exit_mutex);
>  	if (!test_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags)) {
>  		set_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
> +		in_signal =3D test_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
>  		vhost_task_wake(vtsk);
>  	}
>  	mutex_unlock(&vtsk->exit_mutex);
> =20
> +	if (in_signal)
> +		return;
> +

BTW, don't forget to update the kernel-doc for vhost_task_stop().

If the worker is parked in get_signal(), we don't wait for it at all
anymore. We just make sure fn() and handle_sigkill() are done and
won't be called again.

