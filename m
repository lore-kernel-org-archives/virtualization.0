Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797744892;
	b=lK5KTEpkbK7yNU6Gib7+/87gmoglQgxbLcCiC4aPXamvGjrR5wEjDw5vvBeuWrEIKrq6
	 HXCDvyZr+XjZ7uRLZ+bYuRdUpl/rcvATngWYNdm2Yy4MyctVRvUG8X6wTPy/NdLA9gDpE
	 vz+jWXRSpy7OlraXXQCVJbv/XSmACgYz99nipDpuOSi5apeio6BwLX5XoJliZ1IzTVZCF
	 2Kys7ROOeVYiR8P8ccVjivYaX73iwCp3ILl9it2ESlZmTy8fGLT/06R+nU3rjTIWRDXvv
	 /15Y24ev6z0ulISlBUI/u5ErPCcKLkXIuWe614ZiBWELY7yklvGDztas1/TQDOSDocQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797744892;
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
	bh=kDcqRTpm1dh+xrBWgR5PMdRz/iNVm/7y9zfxeJFIPuQ=;
	b=eNkzho0sxLOEfGUE7m7GL6dO4jn1yOxeGO6KCV0+JWeHehV3e5Ja8/FjHmjGUxgbjf1a
	 Z4C9DEFEBlAgsy2QZO0t+/g5kVWYIYhl7rrvuHy3ThVwkep+wcGBgeMQOvAVjXQnLyVHS
	 WaqBxWFnXsnz/KKu/weHlfhUnlvYJgxuRB0tC8UdKsjS3M5jdwWKpl4qahRov6C/1Hl5f
	 pNZGRzkyC8tNe9myB3TjyohqQb5k8LwTQe3uNHECw2+VrEnhdlmTzUeaGPuP1/xib+EAM
	 zyO4ZH7sSLvfFgZ5jXZKOh2W3C25rH+lrak4+l+h1qFvC2zGfKMQzSPGvxD5bMPKkiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=Ju9SikBn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.23
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010023.outbound.protection.outlook.com [52.103.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B99606A325
	for <virtualization@lists.linux.dev>; Sun, 20 Dec 2026 05:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B99606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=Ju9SikBn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zOkBAr+dyfwM2u4+HZVZCPmkz+gz4lho2FJuAFa1yfr5auWSFn9N8UCvCsVIRYubKYNPIF61j7H6yny2EkmN04bnDnI6xQINPCMCzo2j1v8KJJR+Tu+Y1Fgv7et+XKGnE2EDdgBjloonveGJvobAa2+hp/2i0EHS/V7Npls0q6BxiMHi8QnZGanTk70Nsq3MH14FfyqpU6MYZQwhEGvVbF78pflKcoaNqJGL05JvxGRWtwWs/GMfkJo+T8D75r2GvJfgv0Nyd87b6Oc/6pFpEjQ8XvfXVrv1DkLd2q/1kgaTgWQtxUhMJHBOQ1HdsP9M7IRZfuLxORcRrkyu7EBTwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kDcqRTpm1dh+xrBWgR5PMdRz/iNVm/7y9zfxeJFIPuQ=;
 b=DlNGCsQ1dQwg07lh9LHV+AzkJ1GHTluywAdFhhnBVik+iDI4cnadmm4B3/6kUEgLNR3XXxqX54in2bjDsKBNhigdZ8WW2LpzP8KDYfYPbdlU9i6prg4egy5yq2CWky1uOsTo43WN7vaqgvDRd6PysOIqoRi0WxOec/GSLzBHDisuhVhP2LfVFmVFU7ERf2h6Nr0WVsXWWDR47AqXbtu5Md4uMuqPGadnfRdjzVshYeoOR799Tf2AznNhR5aSXB2EYJ3wCCeOlbhB6wvej1K1iFPafdwbHSylulznfmkMJuHplwCYmgHIw+9EWqmpd7zKzsOcUOueNzwxlzP8WmMYEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kDcqRTpm1dh+xrBWgR5PMdRz/iNVm/7y9zfxeJFIPuQ=;
 b=Ju9SikBnndGPoITBF7e8U96uFNntAtEwKsO782o7dDKJrfQZwnJoUcLtR9gNdFJ9gngY1nuPRC40RHPhGFoo2f0+No92mAXjyIa2u+FrlU3MmIRmF3nvXvs8lYk7XRHxljMiwxyp4MdmuRBvQ9Xc3QmoUlJFtlOH2eGV33J0LF1/2oBB6qwqRz9tkN4uOKlQb44rYlPyFscQV54rNd5BCvcrMI9xNXoyX59kNlLn84846oqHBpl0aJbr0pHiT49GLh1Tx//sZfs1BtbdrwX68QdXNaUs13H9HsAGjyeX3c6TA5R5iRVykj3//ibAN71aLlGP5AiIvVaahu7U9FaI0w==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TYCPR01MB18465.jpnprd01.prod.outlook.com (2603:1096:405:390::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sun, 20 Dec
 2026 05:34:47 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 05:34:47 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH v2] virtio_console: Put device on failure
Message-ID:
 <OS3PR01MB102515B9123157DB9BC95DEB5E75A2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <michail.tatas@gmail.com>
Cc: <amit@kernel.org>, <mst@redhat.com>, 
	<arnd@arndb.de>, <gregkh@linuxfoundation.org>, 
	<fan.jiaming@hotmail.com>, <virtualization@lists.linux.dev>, 
	<linux-kernel@vger.kernel.org>
In-Reply-To: <20261218235850.598921-1-michail.tatas@gmail.com>
References: <20261218235850.598921-1-michail.tatas@gmail.com>
Date: Sun, 20 Dec 2026 05:34:42 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TPYP295CA0023.TWNP295.PROD.OUTLOOK.COM (2603:1096:7d0:a::7)
 To OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <3c7ef80f-05cf-440d-983f-8766e86d6d15@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TYCPR01MB18465:EE_
X-MS-Office365-Filtering-Correlation-Id: 457d9ee3-7b74-4cc4-3958-08df5e5af521
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|15080799012|24021099003|55001999006|25010399006|23021999003|5072599009|41001999006|8060799015|19110799012|6090799003|8022599003|22091999003|25031999004|24121999003|12091999003|1602099012|10035399007|3071699003|440099028|4302099013|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?bTZRdjZ6WWE0UnNKa0YvcDc5QWNlc1AwejVKNWUzeWVHblFrVDh6WVEvdHN3?=
 =?utf-8?B?VS9KL2V1T0p2L3pabUxmTnMxUFRJc3AwUGptRXZteTRCK2wwb25uaGZoOVFo?=
 =?utf-8?B?Ris3ZHF0MmIvbmlpSGFtYmxWNVVYMEg3MEl1dDI2ZmhyU0lVeS9Uam4xRTR6?=
 =?utf-8?B?Y2w1cEJTMGJ2a2Q5VndoRGRDd29neGZLYkw2dTlDSytwL2ZQWVROVnkrYWhh?=
 =?utf-8?B?U25RSzlOci9uZzJyZVM0UlFKVGdleTRxUXpDeEdnZ1N2aVVybjlPWGdWODNo?=
 =?utf-8?B?Q2xmZ2Yrb0NQT1R4WDdxVjE3dTEwOGJxNkF5S1dLNy9rODVKdzFoV2JITWUy?=
 =?utf-8?B?VzF5aWpqUXlpanRJSTBUaTJRQWY2YlB4RHd3R1JLMkxwSzBQVC9oSnIvT2Zi?=
 =?utf-8?B?TGZuMmtVNkc2c21uTDNVRTVoek9sOFF0a1lxaGppczVnRDhMWFNzdVNPOFBu?=
 =?utf-8?B?SWhNN2RCSnFjS2NrMzFpTlF5MkdMbVJyT0V4d0todVRJaHBwTSs0UWlDcWx0?=
 =?utf-8?B?NlJFMmx3WDB4TTYxSHBZMnpMREIxbFV0cUlMWFhHaHVINFc2VnE2RWJEMmdD?=
 =?utf-8?B?M2h5Y2VWdEhzS1dsYzhMazJ5Y0JhaE8yTC8yOXVscWNNS3J3SURVMGZDVzNU?=
 =?utf-8?B?R2xuQlNlWFBZTG9QZjlXREJ3Y25WVEFFb1FPbGNXK01hWnJaNm8zVWdIKzgv?=
 =?utf-8?B?c1NuVzBnbTVPTzdyWEZNdzdpcG5YTmYvZlVBcmRDR3UrcGNJM1dIeExhSm4v?=
 =?utf-8?B?MlFnQ3BjamQ1MUN0R0VWYmZNOTZTMVVLYzNaMTN4bkFjVFR5N2x6N2JuajRY?=
 =?utf-8?B?VWZGTDlrNUhSNWplMlZkWmIzMEtJOEtSQVZhbXA2TFJvT0dRZDFvSnZvb2pH?=
 =?utf-8?B?TFVpQnZibjNNYVF6ck84VWNoODBxRGdWS3IwcVp2RnNKT1I3STUzR3hHQlln?=
 =?utf-8?B?aUZmS2tPTjRWSzFnN0VORUdlQ3pUMFpzQ2Z1VDU0RmFtNHRSN20zU2FXd2hO?=
 =?utf-8?B?c2g3NVFBaS9DUEgwUVJxWThlVkRhV2RWeVUxVEhXbzRSTHM3Z09USzdQOVAz?=
 =?utf-8?B?c0liMFlDTjNWRktDaGtXci9KblVsKzFnbS96eFpQYTZSUkNTVWdjNVlXNnRJ?=
 =?utf-8?B?Q292NEpRY1FwdVA2cmVXUW9SeFFyK1k3WHV4ZXAvNDhjN1hKcTMyZzNwK0t5?=
 =?utf-8?B?SVVqWEc4RGRoMDJZSVJHZ1I1Y3owd3FOMzJEbmZZMWcwaHVSZUNpcGVVWHkz?=
 =?utf-8?B?dnpzS1l5b0FmejJrUEJqSWx6M2cyVS9SWVlSZW13L3BaUjlNK1lOTThEMExT?=
 =?utf-8?B?bTc5cFFISTJqTmMyNHpUQUhDZ3RpUTRpMEd4QUQ4TTBMaENlWjZhSHBLRkQ1?=
 =?utf-8?B?VEtoanhkUWFXNGpnV0ZqMS9YSHZKdkEwRHhScVMvQkpXaWg1TlhQNUExMjZS?=
 =?utf-8?B?MWhSKzZpWE96TW9jVzg4MVlSdXljVmhaWDNLOXluR0xRU25QZVRlY2tXYmho?=
 =?utf-8?B?VlFZSWJLakJCd3gyWmNjamxvOStSbnNZSXpBbUQvRFZFRGtWVmttZTdNQTVY?=
 =?utf-8?B?RW5xUUhXUFBjV25rTVo4WXdyK3FxWTM1SkZZTUhsZFBHb29DQ3VlK21NNzFu?=
 =?utf-8?Q?pr2Q6uKiilz1MrE20uGfXIokqrmKy0GBXqedEuxLwBdQ=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TE9oUGc5dUpWeDNQN3R3TGVqb0J3S2NaOUVSamdRY0VUOVhkM2VjZVgwYU5L?=
 =?utf-8?B?d2JnUHZQczEvUEdHTFpRZERoZENQNTFmcUgxQXUwNkhXaGhyb1U5OWovSlRs?=
 =?utf-8?B?bDdwSjFKMkx3c2ZqWEJydXpxS3FodjJEYnEwOHFUR2c4MjJhSHhHS1IxWmlz?=
 =?utf-8?B?bkZYcy9NbWFzSTFXY3RDazdLMFJYSkJQNzlGLzk0Rk9jdit5ZkU0ak5Cd1di?=
 =?utf-8?B?MVc3NGpmS1NkOVlEKzNHODI3dXJTQWRRMWZtWG53MmtWOHJrd2d6SmJqZWFr?=
 =?utf-8?B?aGRHZkQvL25LZ3hCcjBXL0NuVXRySkdaK1VHZVdlcEZFSlpkUkc3RVFhV1Z5?=
 =?utf-8?B?dWYxbDdHSlNPRzRUWjl0TldOb0Q2bGQ3VUp6ZC9kVWJWZlZXcGtjclpsdUpZ?=
 =?utf-8?B?ZGh5WUpnSWpnd0FHRDR5Y2VRWmpISmI2ei90eTkzclg1V1dZVC9YS3hSenlQ?=
 =?utf-8?B?YU5uTHB4MnNsY3pDeHAzYjBQUzhqRDF5ZnNCcnRLUnFFWjdibHJkd3BRbTg5?=
 =?utf-8?B?c050cE84OWJFQXptUEV4RTBVclBYamlsK2hhS1hySXkxdVVYU21XaWVvbDRE?=
 =?utf-8?B?QTNBdzFZanJ5TEdmclBHTEtuVjB5NnNLRjlZZWFGalBXd0UwNEhHckxuZXM1?=
 =?utf-8?B?clNwcy82UmZNZkxZb203Mm5CdkdaL2pORkNKcHFCMEZTWFVnQVhRMzJSeFZk?=
 =?utf-8?B?Q2EvS2lodi8zRmpyYllvdytZVElHYktxcXFCdkJFY1MzNUp6WUNJTExLOHBW?=
 =?utf-8?B?WEdPbGhIUWZjbi9Qd2tVbWF0clJmazJicWNJT2pONFk4VGhURS9IckFVSmtM?=
 =?utf-8?B?dnFhbUFtUHVIQjBnZ3hleFZKWngyZFIrbDhUQ0pQTmNvRy84YVF1Ry9raEV3?=
 =?utf-8?B?elRoTmZtWE04bm96emRtSVlSRXdqeDhaRE8xN2FCZk0zODh5eDNxSGkvaEJm?=
 =?utf-8?B?eHNFV1grb0RDTyt1ckgzOWRpUWRTR0piWnRTZCtra1ZrcU00U0VYdVV1UWV6?=
 =?utf-8?B?bFFaNFdvVkZYZFB1UThWWklSc21paEZmajRiWEhTY0wrWmMxTWF2ZHdrTnNU?=
 =?utf-8?B?bExlMHVGWFQrVGM1c1JhWkVvUGZ4VlFIQXloRlNvV1B5ZnBVL01wM2JnSmZG?=
 =?utf-8?B?aVBsb3hTQjNOM1JEWTZZOU5YbGlQWGZDU0k1UlI4ZnQwd1dXWHRYT1ZQWURS?=
 =?utf-8?B?T09KL2VVQXZsYXNZLzBhWFVHMTRQL3l1WXJsVkJoY0xjTyttY1owc2NTK3Ax?=
 =?utf-8?B?SEczWEpRRzlzRVp4UlRsV1FzdWllV2tZdXcvMzBQQU5mZ0lLdHVyYTVGcy9m?=
 =?utf-8?B?T0hJVGJHVTZUVmxtbzRTODJOTUY2SXk4WWQxQzA0M2Ewd09RNkpCS2ppRUUw?=
 =?utf-8?B?UDdYRDBVWnQyQ3g3ZTl1c1JBajZ4UlBMMUVPMzRNSnhDQlZ1ZkdvWXA2ZXJK?=
 =?utf-8?B?TWh1MHhxTXVTMGFXWGRmRE5ENWwxMmJqK2ptdytNMWFzWld5NkVoMVhpUDRp?=
 =?utf-8?B?TWdiYVloMHdIdWNTT29BUXZpaVl3QjcrcXJOeXYxMjBDcDZyL2M0VFVHYnFI?=
 =?utf-8?B?a0w2L2NPOU5SeFBVQ09rVnl2YlpLbzRXUEQvaUZZM283RFBDeXhtT3hOZ2hH?=
 =?utf-8?B?WktyL1Z4dEhvczdWM0RDdzcrdnk2SVJ4N1dYRjh6VzJwdEQvdVhYN3FYa2VV?=
 =?utf-8?B?M3FYVEZXd1hubWxJUjBRUGhKM2p0WFJ6aERkTXE0Yzh6WDdNSmQ0eWt6Myt6?=
 =?utf-8?B?anQwc2N3N2ZRQzJBTDBVbzdRcGpJRkRhMHNkWGdScHh6NGwxczZDcVpRUXla?=
 =?utf-8?B?akFqY0hIK2krL2p3dmdSK3Azb1hWZk9DSXRFRXYwWCt6cHREcnpYQ2NoTkZ4?=
 =?utf-8?B?Mk12WVExR3huaCtvQWJkeEsxSjQ5Y1d6RG9OTFhlUUhGc1E9PQ==?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 457d9ee3-7b74-4cc4-3958-08df5e5af521
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 05:34:46.9432
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB18465

> If dma_alloc_coherent() fails, the buffer is freed but not the
> reference which is acquired before calling dma_alloc_coherent().
> Fix by calling put_device in the error path.
>
> Fixes: 1b6370463e88 ("virtio_console: Add support for remoteproc serial")
> Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
Should we Cc stable as well?

Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>
> ---
> Changes in v2:
> - Add Fixes tag
> - Cc Michael S. Tsirkin, as this may go through the virtio tree
> - Rebase on next-20261218
> - Link to v1: https://lore.kernel.org/all/awbGObIpMjR21JSC@michalis-linux=
/
>
>  drivers/char/virtio_console.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.=
c
> index d81d18feaf7c..605fb9393928 100644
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
>
> base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
> --
> 2.43.0
>
>
