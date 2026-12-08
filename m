Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796699346;
	b=2qG6RUB2kbG1EbmVtKTljqN/khAHf66NINBlP0Hiw79FheRvQurG5ve78u9Wb1zoC+cw
	 xzthj/kNzESJy6Zh8FnzRiDbWd1OxaYcv4Dfkb4dsJLzTBilSSIkBo/p0/dOei/NBvpAB
	 PafEgw4I0t5Ab1aET2boCoutWABSelUhXLIB9KwQHVaZLJX9O26W4jVw2h5gUFT9WJ7iB
	 K/NcLiQJ2fKGjO86XlmomKyX52zp0kSkCeYMAb/qdx1UkhHXBp8nFlYZz+IObP128DwnA
	 EGrgdsRig89CIowu1BFCqkk8KJzqoN3zP9K7aBZob0Ze7WMRP7um4zXqjfIvRHGLABg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699346;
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
	bh=4Z1PsjxuaNMKhy6byqoaxLC1qmyGOqUGJvc0y/mqRr0=;
	b=JTE+/IHTr1HgSPtFiEaXiLAeck7p4ayFIghAyVoMzadZArffkDpTxPPJW++cv99DxYxN
	 kKPTnVTH6H1Bv0EIgMm1eLbcvKVr/M/Y3k2MwmVGd2A0X9YZCG3K6cn2+97Wpwj+V4Jp3
	 tmaRGgbhVLVrArDOcsfYrBg7Tol1O1UnqqJYmS9GqXN4p266TNANbm+J50RpOqupyLdUS
	 k9PY0KJ5mOjWXVUAaNGDCz1bGy/oUouCjRk/O3CA4M05ehLyW3grrS+1lCkFOyVODqxVn
	 iUGq/bin8BgraHPANbUhauCF1N0xOxben8j7NGeBmK1d8FAxvDUzLQC/X92dYBBoVIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=EuiZPM5p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.8
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011008.outbound.protection.outlook.com [52.103.66.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10083606A31D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 03:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10083606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=EuiZPM5p
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RdJodK/0YSAC4qZLDSmnEN9deWdPE1xBBGSyqfqkoo+962rEECJKTtUd00riYSeuD5T5NP0rm9v43P99wd6sYtDKLA/4PpYFbCot8ejVU6XqbaNkJ2IOM3DDSm2tTDaee+4ycIGvwyyPFfe9rxRZGg1hSldzDoN72dhNyd4uAuAzSpnSKB24zTlCT7vfUe7/kQsRHo2YThP63Hj8dVuFx5G+ao1EuOU2Ko1WmEmOr05viBF3MwZv7AiOqBzFy3+EejmaP1im1/nU61QsTjN/14OFI3zjVUV2xAbpus4MK1UN8zihV2CacesaF8LJ6ezeACmrO7wiTTrgZ1HQJwFqpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4Z1PsjxuaNMKhy6byqoaxLC1qmyGOqUGJvc0y/mqRr0=;
 b=E4T8RhLJeGOdk9VuHEE//BRuubV7KUxcCYsXbKARlBQgaLTt8noDLynFGfhXinKH9uoWeaLU7h9GQRMj4698afCA8A15xFWXIa8tS1Rw5yAteiRhIUJ9oUo5lfeXn1uVwBOCGNRGDbA3Kv7mWtnakOD6jitrpq46+JQdFYY9dDUlIrAC+tYXZiwXBufx+sHTzHa0mHTKDt56UT6eODFX8w2XsOSeexAEOUCCO08zt8eg96BoR8wtIPdBkOf17wHqEmJAQxD28HtKyogBVp/GGio70BPIXGO/RQxaXcgr9dT9w7rBXMjcfMiZ2IE1Muc3IWVZHlLz2cPw/3A1+ffOZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4Z1PsjxuaNMKhy6byqoaxLC1qmyGOqUGJvc0y/mqRr0=;
 b=EuiZPM5pwvmYWcGoCHjMl1tEbsyIpxPHfpEwv7fbzxev/HhdGmCVL2xew6DuwOIQXQ2OmZ6Byl/2eHtc1/OskyHGCCjBUWg/NUqpWwDuajk8GetcBWJnlyS5ciFdT9wUmW1D4NQiksbSIPER8E3BgoTYTIx+EEJPO/hqy0tA84l4xFJlkM9XQD7ld/f6dPNA1c/cuoxPACg8hYpPi6ExG+sxLDd+IhOwwAWA6y5s6cLkrtCUCyq3wBK6l+Fi651j0BGvuTzTSbppltUvyrYAJZr9jgrXwVasWClYOjXGWlJblFuetWHqopyvHG9EtnMISZ/KyjOqw0jOZQ7WsO17hA==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TYCPR01MB6672.jpnprd01.prod.outlook.com (2603:1096:400:9d::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 03:09:01 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 03:09:01 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH 1/1] virtio-mmio: free the IRQ before tearing down the virtqueues
Message-ID:
 <OS3PR01MB10251982D863ED3EA4498D83DE7562@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Zhang Yuwei" <zhangyuwei20@huawei.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	"Jason Wang" <jasowangio@gmail.com>, "Eugenio Perez" <eperezma@redhat.com>, 
	<virtualization@lists.linux.dev>
In-Reply-To: <20261207104833.1048288-1-zhangyuwei20@huawei.com>
References: <20261207104833.1048288-1-zhangyuwei20@huawei.com>
Date: Tue, 8 Dec 2026 03:08:49 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TP0P295CA0043.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:4::18) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <33147165-65a0-4c80-87ed-fee67d9cc0dc@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TYCPR01MB6672:EE_
X-MS-Office365-Filtering-Correlation-Id: fd4fe778-784c-4ead-5b54-08df54d89a62
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|6090799003|5072599009|8022599003|22091999003|24121999003|25031999004|15080799012|23021999003|24021099003|55001999006|25010399006|8060799015|19110799012|440099028|3412199025|11031999003|12091999003|3071699003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?TGJVbGVnVUtiQjlPSGhtRDRzVG04NndjTEd0SkY4YWRUQ1ZmUFY5VjJRZU83?=
 =?utf-8?B?dUdaS21lOGxZNmorZEMycjhhMkJlbXVZNU9PY1hLZU12eTFKNzBzTzJIOVJ4?=
 =?utf-8?B?b2Jjd0hGeDVoanJ4TVYvZlM3Z0gydUYzdG1aT3BvVVdYblBGM0lSaEFYRUJ1?=
 =?utf-8?B?R1h5d0tkbWlUTkc3S05ZZkdJUTZsS0hkMmNYTmJZc09yeXp4RUdPVURpdzlo?=
 =?utf-8?B?ODV3S0Q5cUhjUkgvNnFBVktWVFp0bzJvQUVTeUZaSVd3MUlPNHRVNTBOYmph?=
 =?utf-8?B?NkZMd09saXQ2TVI4RzNmMVlPRHY2Umx1QVROblV5NkZjMldGRHNpbndaai9M?=
 =?utf-8?B?aUU4TlFhTWZHbGFQcXZMWkJBeWp1WGw5dDg1RFBkNkZYQUpIUjBncnBVVFkx?=
 =?utf-8?B?d2YwVGhIcXA0ZTF3U0FJUkpLajAvL1RidERmZ3AxTEwvb3ltekovOCtZb3dY?=
 =?utf-8?B?WjNWNFZxQ0E1Z2wvbnRCU3F4RFJ0L2ZTWDJHNWlhYTUwUmhIQ2N2L01UMzUw?=
 =?utf-8?B?NDhRUTROOEh6UzFwOHcreHl3bDhudG1ZR3Nqakp0M3pTeFo0eU1JbnN5ZlNk?=
 =?utf-8?B?Q0NnMmY2ZTVRejVhM2dHNkdYZHFoakhtR0tiY00vWlVOcm1nOTdiRjFqQ1Nn?=
 =?utf-8?B?KzVqdDFrRnd4Z2MzaGhIbjhYLzJYYkZBV2FLRUFKT3RCczRHaTlBUWxBSFNi?=
 =?utf-8?B?d2Y0SnZvMmpqL3VWeFozS2RUb2xxWVoyRE01UXFGd251MWNpSVQxRnFqcmow?=
 =?utf-8?B?RGdtTS9mVFNGQVhxaWtjUnRjYTlrc0t2a0VGNUs3WXFEaDVhWWwwNklMWmxv?=
 =?utf-8?B?NTExbFphajM4bXNLWEdlK3ZTK2NLME1GeGVGZnBwZzY5aDJicEhHRjdYUXBw?=
 =?utf-8?B?RGpIQmJpeWJobjBJTEpJWnVSYTZZQ3N5NHY2Ry80SFM3T1B5ZDBseGphSnpl?=
 =?utf-8?B?SDFuRHptT1Q3K1h6dUlNeXMyQ1oyQkl2aW5ZdHRraksrWU0vSk9TSjJPYVZn?=
 =?utf-8?B?YXZVUlhjMURDUlFJQmo3V0kwWXR3dllKTnN0VlZ3Ymp0SGcwb0pnNForTXoy?=
 =?utf-8?B?eDhSUWNvL2tzTnBJNWtBMVh3WHlGcVh0aDNGZXB5bDdGSTJkdU1oK1pSR2t2?=
 =?utf-8?B?cWtqRVZUdDl6azFrV2ZiVDRRNUswYzQ4UUcrcytqUFpuN2YzTDYxc3V5c0NQ?=
 =?utf-8?B?d2RIb1loSUFpcGZZOFNVRXNRRVQyd21VVjJhZWhKNGdYNjhCWk1LNVVaMEk0?=
 =?utf-8?B?MVhCMEppaUZZbFhxcFhJc1dSNVMySUcrOXIrRUZHSzIrcEhNcjNBQ3BKVE54?=
 =?utf-8?B?MHFxTnZ2cVlpbGF1QjhkVjhlVU9Wam1WbFBHdXA0SUtTQkxxTlZqN1ljOU5w?=
 =?utf-8?B?bmI4eGZEVDhMbDdLZjY0SUVYWnNhUXQ0YXRYQ3ZXeWRreHBIUWNYd1YvVDhR?=
 =?utf-8?B?NVdYczBTdGRoWS9idVlPUkVhTW4vdUMwcmdKVTJSbWRTdEZBTjArTGRDdnVP?=
 =?utf-8?B?MkY4OGluTDE2ZzNvQ0xlVDZmMG8vRkQvSnZ5c2lLR0JKUWE3ajVhV1RoMzJH?=
 =?utf-8?Q?3iMjm73A+ZeQ8ux4VqA90xSEi4MxgJBwm8TqhmXtf5yBGa?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Tk92YVBnMnkwSUMyUUNDTE9vNTA1My8weFFqNXo4NURxdFZ0amsxRnNFQjli?=
 =?utf-8?B?NGM3eklLY2NuWHROWWtIMWxrdzR1ZzNqNjNoOVNiSE1LZXd2NStwSkwyaHhU?=
 =?utf-8?B?NW9oN3JzeUpOSnRMaCtDMXZQaWZOOEl2WkJhdDFFTERLZDRGL255YUtlMzFU?=
 =?utf-8?B?WDNxTUlXc3VWL3BzQ3cremc5QmE1TW5RWHI2bFgwQzB6dEZzQ29wTjRoQTVT?=
 =?utf-8?B?cERDQldvWWJWeW43SlpHYW1NU0pFb1hmcmdVNkRZTmlMcHZhZVcxYUgzVlht?=
 =?utf-8?B?alN5TlhsQmN5cVAwekR0RU5ISy9yVVYrMU9Yd3FDNkJScWk1YUxLNmdOQ1N2?=
 =?utf-8?B?UHhDekhtNGEzVkJYTTg5ZTlwYklGNjYyY1czQ2pTQTJMcUU4VDVZTVJZOUdr?=
 =?utf-8?B?MmIxODNPSGNmTHJSYkdySFR0MjJQd0VQZnl0bXVUYWdOVDY5Z0s4MHEvaXl1?=
 =?utf-8?B?emsrVGNpalVVZGkyVldKMHJkWFJUeFNqVnBkNzlSTGdETDZPMndnQ2h6TnVB?=
 =?utf-8?B?RlBxUnVFdjRVcDMyREFSYUpPSk5qK1Faa21iRFBzSHV6QU1HNTU4bFBDenVz?=
 =?utf-8?B?eXJkdUtiZDJBVWhCVlZiOWxQY3FrN1UwZjIwb0dUZ3I5c1NqWUNmbURpMHFK?=
 =?utf-8?B?Q2tVSUZMTHJuZmQwcUR5TDViQ3g4VXQ1RXlCUSsxRTN2Y2ZXeEZEVnlwSzlQ?=
 =?utf-8?B?SE5seDhEWEdiL25mZkNkYmZhRzJwNkErYTlWTHhUZ05oMndIUVRhYnovQXdp?=
 =?utf-8?B?WklyWjBLYms2Z1Q5bmR3MzZ0UWx2NFZHbUtPdjcvQmRsQ0NkeS9EZ250T1VZ?=
 =?utf-8?B?RCt1WS9YNExvZGZBVzVkVnFIWGJHRjZJb0pvaUFZQU85bmY1ZmdJekZPNFVJ?=
 =?utf-8?B?ZWxzM2JTWXlkS05zOVRzZjVjcmF4MnppejhvK3UySVN2RjNFczRPb0pENlJZ?=
 =?utf-8?B?VC84bGlpeENlbkMyb0pFM0IwMkhqQlFlUUlHZmlFWGRuMEV6QUlPQWhYYzlF?=
 =?utf-8?B?c1U3a1RWcmMyUEJCcHRVMGpXWXRIYVkva2JKWG4rLzhtb3RnUlpzV2swbk5a?=
 =?utf-8?B?Q3lZVHg0MkNEL1hjNUh3UTcyY3JaVmM0RUZaNXBWVS9wUS8vdmZRL1NMYUQ0?=
 =?utf-8?B?RzJya1lSSGxBcGNxQ2NmTnNSL3JOV0hKVXRod3ROeGgyemEzRFVldlNrZEpJ?=
 =?utf-8?B?QWdwS3pHY3EwWGVSQmswYWRaTVhhZU8vOTArclR5ZGFMRHNOL2srQVZXYTVi?=
 =?utf-8?B?TDRxZDhBVGdaZFBMQ3M5RVZHbVBHVXJhVktBRlJIMy9EL1NBQktWNDlGaTVn?=
 =?utf-8?B?OEFkK0tQaEsvTkpiNFQyM2ppd1pzUG1oek9LeGg5Sjc3U29rczdCU0o3b3B5?=
 =?utf-8?B?cjRHT0VMWW1DVmxkZzM2TFVGOTdkNFpyeTdFVkZNTXVhbHhta1pLUUN3OUNM?=
 =?utf-8?B?ZExCQWw5bjFCN0pTQldOWXZ0NWdMYnhua1AyM2tWS0ZlWkphSzhTQUhaTkl0?=
 =?utf-8?B?OGh5eE43R1MyVEZ0aVBxUGNnaExNZnB3SlR4MG1GTy9iVk40dkh1clVTRnVT?=
 =?utf-8?B?OENENy9sT1VKYVoybzZpdXg1LzBSVkppYUJiUVdER1JiaVpaRWFXUW5PdTF3?=
 =?utf-8?B?MDEzSlpmRjJYRHdDdmtORVBOMmtNRW9hSTRZQzRzNElQVTQwMkhoUDhPTE50?=
 =?utf-8?B?cURqZEFwUDdHSGJHWnMxYUJHNWk2Q0lQY1B2OWsyaXBmaUU4ZEpWcVJqUVkr?=
 =?utf-8?B?SjlUcHpGK05YWGUrL2QvRVJXbzFYOGRBYW15YjBseEdmQmc0ODRwNFh1dTlx?=
 =?utf-8?B?R0JzUFRMeHZGOEg4OEhaZDYxRHhxYm42YkdTYkxhT2g2dyttMmd3b1dOWDRY?=
 =?utf-8?Q?r9u/Pr1Spjq3c?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: fd4fe778-784c-4ead-5b54-08df54d89a62
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 03:09:01.3456
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB6672

> 	free_irq(irq, vm_dev);
>+
>+	list_for_each_entry_safe(vq, n, &vdev->vqs, list)
>+		vm_del_vq(vq);

If I understand correctly, dd75508e6fe7 ("virtio: synchronize callbacks aft=
er device reset") already synchronizes callbacks after reset.

For virtio-mmio, this translates to synchronize_irq(), ensuring that any in=
-flight IRQ handler has completed before teardown proceeds?

If so, which race does this patch still address?

