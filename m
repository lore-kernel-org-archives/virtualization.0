Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798715464;
	b=KdgL7jh1KzK1i5ZWDYWUqYdLmhYRxLEY1o1So5T2qYtHOkZqEut/pz4z16E1TJRK60/8
	 z6WknXjA2HwZ0VAuc++069M1Y2FL4T7Nlj54BCRX/Iu/I8blS+5ZPuL70GY7kNsRSkJfj
	 RcMZsGEujE2HKDgdS0aZHiwlM27cfhDlhE1v3OhdyvoeFEU3VMdXGOxPrBfn/PCjWmYvZ
	 AoviNAi+Kbq797qjc/zl0HbsC+YK34gZDAfk06xs7Og/yUnYmcD+1dXtALg9bcg66T01F
	 Xolc2wKUM9/vQ8yM2LZwp2uoWxP+kp/Kf8mOuns4Ld6x8adPwaicQ+FTer05kJIsQCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798715464;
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
	bh=RMKYNRrqwQyD262DoI7UvknM1Vy0PwEE5JBKR6ptA6g=;
	b=k1d9ivi5wN9PAdiBbaKUK5mSK5u17wRzrkqLgln7oo70E3sttGzovjRvPswRI2v0yXgr
	 h9DIvluHbVq1jxXT/8Ztbv18SaJ+94fZDD4V3vyy0T3+WPkUWb4Suqx0OVPpW4JWR61zv
	 wHXP9xg469BF0XPewBmSGGhGV+gjaOcgGb3UR700MkMjxpS7NxpVQ9dxAXOsmeHA60Wqu
	 Kw1SxhPWaVS0EHhu2Hu+Sy77a3aiIVffEw7See4gCTWDEIzCIIUuf4hzsDucS9bnKaRt3
	 2VS4y/zqbk5fOnH1maiBibz1wUztQDtc02vKMtEFrG3lBTShCuyWR/bNk+MOOk4hm2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=V5D7H2wy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.10
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011010.outbound.protection.outlook.com [52.103.66.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E5C606A696
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 11:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99E5C606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=V5D7H2wy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G7ikFoliliSNa2lILYtFlj15lLwZsOdEDYzKxWNvNDG+kMlyPlg/FB6YF1KoXWznI6OFwI1jkF60Cjf7/MRHEwPYlqvcFwhabNKpEO3kYQggT31fTBaa0gaiV2UXh5FeIEXnfBj1jpefRwmTcrMrX3SNGNEWm7tGb/UT5L2RGI8H72hg7BdhcvJttnfVW3wJWuXKlVAdqstCs3ehrBD5NFCRZu2csqTl/L0LBozS2lW1BiyOTcCXKjrLmAe4BC3o42hkRO1ddMq+5oIRvlhlIekHDd69l/pgerlV8u2Ryt2u87F+U6yrGV8pKlCVJH7pV4Lwra27mXTSLfUq7kTRqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RMKYNRrqwQyD262DoI7UvknM1Vy0PwEE5JBKR6ptA6g=;
 b=RdLh0ktLTe7iRe8xqifafMdjQ/ml04LxLoeg+rB6T+q/0JsmJZAJt9kOiCs9aP5hgB2QpLt7vjy51MV3dW3qQTjzEA/XHOeAaslacfUOz0lyWf53Knsl0dTbsK1lE9c3CTcLsnwlrG25N42fyLF/VFT2/tqPY/J5QWsPnkKc07pkefxQCgjB1orka7kCEVF7PH3uZdT07oAgOMwsXj53NH8l+QXbjUIPT8rLiJuJYa9MP2ml9RnRI1hK5MOI+Su7A5brRCgqChI3DySkV3ZB30V9OKppbnxDdFDqxu+qz00G0+z8DdyEhX7NSf948H7KHonjmLRwau/tNpXcT0J76Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RMKYNRrqwQyD262DoI7UvknM1Vy0PwEE5JBKR6ptA6g=;
 b=V5D7H2wylpVunt/ZaGsZm3ZDbzyO4mCkTfaglAUeHweaT8h1b83oaS2RD7g0BG/uvsvMu9eOCo/o0gTS5SghzWdGF3BRrtjflJv+YTl2zzHDH+qi39JfWER3Pgkd8QOpSEkZ4iZSqKsMkZvguTm/FyiIfiYDFyTulftxjy1/KLxPWCBXJ+liWv0P4TkmvGI4Zlx8aCqwPiGDr07qt8ecvUjuQFpoToAys9ySIIvjLIGMPdtb7CNIF/sdcAjHWOlNRt+SDgvdzXI2hHG/KnxjeCNWfVJvGOlemGstYe7DoWxmMKWxt7Oax+AYnkkR+syDQDrt1vTdjxSQbkbqrfMjSQ==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TYCPR01MB8294.jpnprd01.prod.outlook.com (2603:1096:400:15a::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 11:10:58 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0779.010; Thu, 31 Dec 2026
 11:10:58 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH v2] vhost_net: do not busy poll a virtqueue without a backend
Message-ID:
 <OS3PR01MB1025169B28D8DE0157E19E476E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "=?utf-8?Q?=C3=96mer_Mete_Kaya?=" <omermetekaya0@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"=?utf-8?Q?Eugenio_P=C3=A9rez?=" <eperezma@redhat.com>, 
	<kvm@vger.kernel.org>, <virtualization@lists.linux.dev>, 
	<netdev@vger.kernel.org>
In-Reply-To: <20261229174537.576145-1-omermetekaya0@gmail.com>
References: <20261229174537.576145-1-omermetekaya0@gmail.com>
Date: Thu, 31 Dec 2026 11:10:52 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: SE2P216CA0022.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:114::9) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <c98580e0-3641-423e-8c25-1e519fc117da@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TYCPR01MB8294:EE_
X-MS-Office365-Filtering-Correlation-Id: f6e3878f-94b3-492a-5c6d-08df672ebec0
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|15080799012|25010399006|23021999003|13031999006|261223233016899003|8022599003|8060799015|25031999004|5072599009|6090799003|22091999003|24121999003|19110799012|24021099003|55001999006|3071699003|3412199025|440099028;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?MityT0ptY0pjVy9SUFpjVC9pWnd0Sy9EN2NRWDBrck9LSm1QSVIwbGIzY1o2?=
 =?utf-8?B?YU9YTXFaTExiQlRLN0FUVGNTdzFRK1R2OXN3U3lxU3F3UWl0ZGFOOFF2dk8z?=
 =?utf-8?B?QlBUWWM1S3hkQzNEcW1ibzFtcEhMMXBHblVzRUxhTVhRbzRaRm5Fa1FrTkN6?=
 =?utf-8?B?Q3g0UDdyZnQ4bHYxVVlsemh4eUNBZ2JMalRIcmx0aEkxNU5BTk1STW9wMGo5?=
 =?utf-8?B?Ulc2OUUwU2JxUERmL0pUYVVlcDVCb016ano4R3JoWUxaTzU5VHRzWkplSUt6?=
 =?utf-8?B?bUdhTGpJb0loTFpCV3pNMXFNYUwwS2xweGNld3Q2VDJGMVMxUnFER2NGcU5S?=
 =?utf-8?B?SUVWRXNmRDNGOThPdFIzR1R0OWZtdVVQVjk4ZWdaWi9sVkhkUHVhV0pPUCty?=
 =?utf-8?B?UXNFMFhJclpSeks3R3RYYllScy9zQ3puclRnZTl1MTRvVFc0ODFjOVcyYUtJ?=
 =?utf-8?B?MzFOeDBCa2lpdWVwL1NTcTlXeHhnOHpHQVVRbDhCblZQMnJzK2drUGwxbTBH?=
 =?utf-8?B?MkppQWlhQVRoVWQzaFRRUXgxcE5RQ0pMeksvaU4reTluejNrUXMzODRGQlJt?=
 =?utf-8?B?UXR0Z3UrZitRRUYvemk4RDhZSHhMejVNUWw5K2l4cmpINERzTmhIRjNDWmlo?=
 =?utf-8?B?bS9HaFY3MFlOeE1vMXVKLzIzeXY1VjZNTFZVQkdtazFTQWw5M0RZS0pmVmVo?=
 =?utf-8?B?SlVHQ0lHSUFEVkR2bVBoZjgydUxBbStWRHI4Ym1SbVFDTHo4R3I5amVHbDBN?=
 =?utf-8?B?VU5GbHZZTFZMNURldkZFeXQzM2hJLytOcEdTd0JORW1OdzVRaC9xb013NmVY?=
 =?utf-8?B?Wm1MZEczODhrSWU5YzFCRnZZTUw3aGh4QkxUbjJ6RzNNYnlIOEQ1bU5mV2Ix?=
 =?utf-8?B?Y2c5QnEyTEp3ckIvcDNTNkZDVklhSTNtOUxVMjQ4bDVIcTFrWjBaTm5nem9w?=
 =?utf-8?B?a09UZkovOUhVOFhDaVpUb2g3SzVTNVpDSVlQVmJ4NndOWUdwdVJXeDh6WnVN?=
 =?utf-8?B?WUMwRVlhUFUyOWtiZkdlYmN0cFJkbm1yTE51RkZCdGFzMzdjTkFaUHlEZXZT?=
 =?utf-8?B?UlVYNUxGaVRWOGdrN1pMcXQ3bWhBTDI3VFJBY0RrQ3pmYjV2M0tQemdORldj?=
 =?utf-8?B?V20yREh5NnhsL2wwcVVMT2FFL1dLN1YxeWp6MThzbFFBN2Y2cldOeWgzclAv?=
 =?utf-8?B?dnVrV2dOZjdxR25MZmpSMEwrRmJYcGt1Sm42UWU2UU4velUyYWM4U2p2YWhJ?=
 =?utf-8?B?TzVQY3JsZmdtQS9wS25mQ1NKSjQ0RkxBMHIwQ3FLbCtKOU4xdHdqWTNhaURR?=
 =?utf-8?B?Y1JmNFhXc2ZOcUVWaTdvbGZhKzZDcHhCQjZ5V0xNT2JyUHpibzgzNTVuSFpt?=
 =?utf-8?B?VkUzL1JBWjJXa0NBNnZhdVdrdVRlUElybStNTnNLbk5ZZDBzb3lKWHVYdFpN?=
 =?utf-8?B?YTV6a1pTTGJOMDRHZW9NL0pUdy9DbFdvdmQ5Zmg1RmZTUXBTaU5iMG4zeVcw?=
 =?utf-8?B?MDlkYkRsSUZhSGU0YXR6ZlJvQkloVVpLTERnc2RVY2xOQVd4aEN3WkJ2NUpi?=
 =?utf-8?B?TGNhUT09?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K3BaK3NjRk5nUTdvc3l0eEJibmxUMVB3akYrRURpSzJrV3h5UUMxOGpuSHBu?=
 =?utf-8?B?bWVqVVFZRkpmUXh3R21yaG0yNHlRKzlMeE5WaUtnSUEwc3A3cEtncCtXQ3R2?=
 =?utf-8?B?emdHc2tsRlB0cmJJQU90WllDOFBSaUQvbi8rNHRpa0VqcUN2Wkd5M2s3Q3By?=
 =?utf-8?B?dnBHZFhOWkR3cGJDQ1RHdFZtbW5id3hwSkgxaWtZS2JmYStsR3g0NGdTWmRD?=
 =?utf-8?B?SWRhL1FoNjhSdzR6OGdpZUwxQWxQM1BFT0FRbTlOc1BjRjVIK01QNTRLODN3?=
 =?utf-8?B?Qi9tK3hVNHk5dnZPUmJSQmgrRW8zbTNmSVN3UzNjaVQvYkRaUVdveVdncG1L?=
 =?utf-8?B?RzNEWFNHQTlpWW1la3dLVlA0QTB6SnVacXpGSE45RTNKU2FteE4yZzJBSHp4?=
 =?utf-8?B?dkJ1elhWZ002T1cxdGFsVG41ZW5iQlBKZkNhbk1naGZqdnRWeDMrT2tYL2VG?=
 =?utf-8?B?bmJvS3lkQ0trOTdXY3FKYjRlN2RHTTlvUTZaTFZIMFptckovQ1VqbDBjWHBN?=
 =?utf-8?B?ZTY2d25Oayt3V1lrc2hQSkw5dEtIQjdtM1R6andBSmtFOWtOaDdiVUw5WlZB?=
 =?utf-8?B?d0R5ckVHNTNzanZtREpUSXFvbWxsK1hDRXpaNlZXQnVyNXlESERrWEV2cE1s?=
 =?utf-8?B?UnNMRkVJTTBGVW96a3p2MmF0Mk05UkF3dSt1Vkp1cHl0S2ptQk5qQ2hWRHFD?=
 =?utf-8?B?N295TEJpR01QVHAxWi8vMDkyWlNaakRRQ0EwTjcrV2M1RTd4bCs1QmNnZmhL?=
 =?utf-8?B?bFIyb2tYVnpuc1dRVjVMRWFsWHVGRDRONTNHdzZxV2d1ZGpJMnQwR1FWQWZN?=
 =?utf-8?B?NzZ0TjZxRE5mNDNvNG02WWhDQUNWTCtJa2NTWVErMzNLeXdqZnFLc29YWmhS?=
 =?utf-8?B?NkgzRnNWOUdSbEExVUE4MmZqWHM2WFZhVXEvYXRrYWdBaGpqUkwwN2V2OCtO?=
 =?utf-8?B?ZVRlZVM0b25FTnBtaDBVSUptWDhWQnNKTEtzV285NGp3MjQ4bnI4TkVvM3Nl?=
 =?utf-8?B?V05VcXRuUDRrY0dHa0VTQ2J0cExMenZqZXlEbDkxYXN2Uks0WHMweHQ1b2ls?=
 =?utf-8?B?a3l3SytqQndtem1KZ0psRDFJakhwVjB0ZEFUdEprWmpwU0c1cEV4WWFZVW9O?=
 =?utf-8?B?RStXWVZKSW8zQStnQUZqc3NTKzN0Tk5GZmk1dzRYZ2JJbVFCSDdFRmN2T1Ay?=
 =?utf-8?B?Lzl2MzFrM3Mzb0pscVlndVlGME14dkxmR2J1bHJWT010QW5QS05KQTJGWGly?=
 =?utf-8?B?VjlCN3oxMFJEakxrakhjZzRESlI2Ly81Y1FwMXBtbVJRU1h1bERDSFJpQ1pE?=
 =?utf-8?B?V3c5ek9zbGxvZURDKy9hK0RvVTJ0blQ0Y0dpMXo2WWl2ampmamlZRFBqSnJ6?=
 =?utf-8?B?ak5mZWxtdS9kTjRza3c0RkRVa1NSd1V2eE1FOWpndjJPbmRjWFFWempsVzgx?=
 =?utf-8?B?OHBTb0MvM3AzSnN3cDdIeGc3VjBzNERvUmNTM3JGcll6Y3AvaDBmVUx2VkF5?=
 =?utf-8?B?NENVU1ovbldYelplMlJGTFFFYkRiWkExZm40eUV0NlozTGdYUDJ5MEJueVI1?=
 =?utf-8?B?bUl4alRuYk1ZWnQwVWo1UXMxelJ3REVHa3Q5d295SlRHdk1xWUt0R21CQURm?=
 =?utf-8?B?L2doNHEreXNTMUJ4SjE4K3ZtRXg4TFJJMFlKbXVoS0k3SnNsd0xVaHMreTcv?=
 =?utf-8?B?SkVoQlFjSHh1ckI0VDh1TkhZc2lQempaRUh5TUpOTW9uSlU3Nkwrc2w1cW9x?=
 =?utf-8?B?U21sTWloaUNubEROR2poWjFzSDQ1bW9xSGJIQmJ5U2VGL3NHMkJTT3hYdEFV?=
 =?utf-8?B?c3ZJS3FxZzZXVCt0TzBvVzV0dlZYS1Rsc3l1T3gzdWgrVlN4aU5YZVBJMEhB?=
 =?utf-8?B?NjZ2S3ZJTWlvTUVWMmY4a1FMUmJUbnVzd080MlpRTkJNUjA4b1d2a01aZ2Ez?=
 =?utf-8?Q?uh46A4DhvSiiXkBAqGJHG49rhtiUWzny?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: f6e3878f-94b3-492a-5c6d-08df672ebec0
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 11:10:58.3373
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB8294

> vhost_net_busy_poll() disables and enables notifications on the paired
> virtqueue without checking that it has a backend. When polling from the R=
X
> path it also reads the avail ring of the TX virtqueue. The ring addresses
> are only validated when a backend is set, so vhost can access a ring that
> is not in use or was never validated.
>
> Leave the paired virtqueue alone if it has no backend and keep polling th=
e
> active one.
>
> Found by Sashiko. Tested in QEMU with a backend on
> one queue only, in both directions. used->flags of the idle ring is
> overwritten in 30 of 30 runs without this patch and in none with it. With
> only a TX backend, busy polling still picks up a descriptor that was
> queued without a kick.
>
> Fixes: 030881372460 ("vhost_net: basic polling support")
"ethtool -G eth0 rx N" in guest can trigger this when poll-us is set, I rep=
roduced it on an unpatched host,=20

so maybe Cc: stable? because this is memory corruption in a normal setup.
> Signed-off-by: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>
> ---
> Changes in v2:
> - Keep polling the active virtqueue when the paired one has no backend,
>   v1 returned early (Suggested by Jiaming Fan)
>
>  drivers/vhost/net.c |   16 +++++++++++++---
>  1 file changed, 13 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 2adfe3678f..7c09dac23d 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c
> @@ -558,6 +558,7 @@ static void vhost_net_busy_poll(struct vhost_net *net=
,
>  	unsigned long endtime;
>  	struct socket *sock;
>  	struct vhost_virtqueue *vq =3D poll_rx ? tvq : rvq;
> +	bool has_backend;
> =20
>  	/* Try to hold the vq mutex of the paired virtqueue. We can't
>  	 * use mutex_lock() here since we could not guarantee a
> @@ -566,7 +567,12 @@ static void vhost_net_busy_poll(struct vhost_net *ne=
t,
>  	if (!mutex_trylock(&vq->mutex))
>  		return;
> =20
> -	vhost_disable_notify(&net->dev, vq);
> +	/* The ring of the paired virtqueue is only validated when a backend
> +	 * is attached. Without one, poll the active virtqueue alone.
> +	 */
> +	has_backend =3D vhost_vq_get_backend(vq);
> +	if (has_backend)
> +		vhost_disable_notify(&net->dev, vq);
>  	sock =3D vhost_vq_get_backend(rvq);
> =20
>  	busyloop_timeout =3D poll_rx ? rvq->busyloop_timeout:
> @@ -583,7 +589,8 @@ static void vhost_net_busy_poll(struct vhost_net *net=
,
> =20
>  		if ((sock_has_rx_data(sock) &&
>  		     !vhost_vq_avail_empty(&net->dev, rvq)) ||
> -		    !vhost_vq_avail_empty(&net->dev, tvq))
> +		    ((!poll_rx || has_backend) &&
> +		     !vhost_vq_avail_empty(&net->dev, tvq)))
>  			break;
> =20
>  		cpu_relax();
> @@ -591,11 +598,14 @@ static void vhost_net_busy_poll(struct vhost_net *n=
et,
> =20
>  	migrate_enable();
> =20
> +	if (!has_backend)
> +		goto out;
> +
>  	if (poll_rx || sock_has_rx_data(sock))
>  		vhost_net_busy_poll_try_queue(net, vq);
>  	else if (!poll_rx) /* On tx here, sock has no rx data. */
>  		vhost_enable_notify(&net->dev, rvq);
> -
> +out:
>  	mutex_unlock(&vq->mutex);
>  }
> =20
> --=20
> 2.43.0
>
