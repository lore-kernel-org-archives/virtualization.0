Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797588158;
	b=IpcQ32h0bKoimhfnh7TwZaRo5gLzRCPUaVU3dAPNIericDMzrup3pKJnN/3MOdSUVR/5
	 hSMGwuaGZ73m54YT1QfhoLXXT6ZUYV62qj+dYiTRh5hbGv8IkOv6IrLrl6Wtushdv68li
	 ZYWriHrj3dl2mnkyJ4GTTmnxE8L3Lq6ue3nrzd95/lJlWCoUSP//2gqSMEbLqYbSHTrHS
	 883T11lyQt6R/FBPepxMPvzKbPZtTC9nNJ+0bHNJ+1Psl7Lcx0MNh+eLzmXRO6YVr/4pu
	 m+VYNY3ezXnDCaUsARV21HMQmzCvPLG+1yBSDgt+XuKPpfmNHi/5JPmkc2ruZkv4IlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588158;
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
	bh=YD5epqDyY68yaRkPsOchN1JfL7WjZ1LnFjrof4cj3PI=;
	b=oe1aB2aLhyJb35Fr+itQhkPVG5TAOgm0HObEZ+UrdDOf1u7ksTIgxgPFA/hNilmAL+rl
	 2kkAX1y4f55ptileFqYydLilMhoSCRWE27iZ2pPMz3QL/9aCbBoBfUk/EwxpiLPItG3dZ
	 Ft9WcNOCOVrElPis7xAqvOj9Gp3IVrc30TPW8IkGMSUm1d8FVIUGSInTLpFSLoqT/77BY
	 mL0dNqm8A1y51eQsXArjgdLEC6vd6m/V8MEgCwSGG3lCU4USvtvuJRkBKZrTBdcafbgsG
	 jqHbKVlVNWmIZ5IhLs/oKkoQHlJC7GdXq2M1ACfshmOAR8Pb9cVi2jaz3ta144viT+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=TpQlnfgw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.21
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010021.outbound.protection.outlook.com [52.103.66.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD90606A33E
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 10:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AD90606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=TpQlnfgw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qQA1lTJB5R9rQ1/Rms+o/2kXmzDkSGKyCGXmGh5eJdmc9uxjFTLHJw3NuFxNjnfUC1cE5eSI20kSR0DwiVyFGI/n+OZS6/q3kZw6etUb/MC9wx3NEtP83XEOr26xDy48XwffC6qcDcGYy25JgfgEQWeg7ecd6M95lKoBTE7Nt+5yisHBuc0HaIKCIUzsiy/oPncpYQXfsNLVSgYJTu+L0/i/JGgu9R02POQeohJScp9FasT4SxMqUKWFB3Po1kB1se6klnOdrnpBRrK5AZd8hQh/Lq45nitHeiG0bnTOoAC9uHC0k1LkmejLTuGVa6a55rgoFuoYKdj3Vpmhv7tLvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YD5epqDyY68yaRkPsOchN1JfL7WjZ1LnFjrof4cj3PI=;
 b=BTukjSbgrW3skYBYFFsTXqNkJtdcfxU262RVBSZmJ9XMDEc9aCCC+EUk/IflRG5IUJi71nIKKhwA8AzzWY4BGVvhIGu+CUWzNPPh3GggHjPI0emk/i9OxX3ZI5Nhe3ZAq4x60HQGf2UyIvkT0D0JaWAG0fFr6jdb1Ys2RMWK9drzyChcB0a3MY3NLjoNvIDjkNfC+WUPhGCMUEijJwi50zovV0F8CsYVxwh0UjlklANVMTX8B5XVHNAe4ccUobbkCkvjveOtxApQgAgpaIx6VrOeBiJFtdXUN0BnU4yH1B9b2oEOAWnhPkqqg65k7az0JXJvpk9vPaCb7+NRMkkUhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YD5epqDyY68yaRkPsOchN1JfL7WjZ1LnFjrof4cj3PI=;
 b=TpQlnfgwV2gp8M5YHCWQXdFz5QWMeSAYFcDINVENA4QTo8YphcFLVsBh8TF8xr74tvboinPA8jPGVtH1Ca/1XWGY85EkDo4UnIb2kkCEpvvFWBK1i64NnvHRCwCS1Id7uWwJP91Y+PpyRqGbSn5sCPHrigjH4DaOsgBHGCzaNtEA3SnB6w34f0TS+I40s07NXg/b+HpwR6zk3dy8yMbOzJPXCz76wJ3arzw3PlpCO3ykrUuoYJIMemS+sGQjRYUUT1wVsMzsafjosrloi8iVsit0fFNsTgRr5WrdL3zmCY4TI9OyLTVjyzZAvnAqABuFsX7IYf9tW4+EGnmDcQokLw==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OSCPR01MB15814.jpnprd01.prod.outlook.com (2603:1096:604:3f0::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 10:02:31 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 10:02:31 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH] vhost: properly report invalid HVA in dirty page logging
Message-ID:
 <OS3PR01MB10251378CA8584C9ABB87BCD2E75C2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <kshk@linux.ibm.com>
Cc: <fan.jiaming@hotmail.com>, <mst@redhat.com>, 
	<jasowangio@gmail.com>, <eperezma@redhat.com>, 
	<davem@davemloft.net>, <kvm@vger.kernel.org>, 
	<virtualization@lists.linux.dev>, <netdev@vger.kernel.org>, 
	<michael.christie@oracle.com>, <mjrosato@linux.ibm.com>
In-Reply-To: <d5d18c61-c07b-4bf1-8e27-91fa9703c406@linux.ibm.com>
References: <20261216213207.455768-1-kshk@linux.ibm.com>
	<OS3PR01MB10251785149A4554B5E416186E75D2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
	<d5d18c61-c07b-4bf1-8e27-91fa9703c406@linux.ibm.com>
Date: Fri, 18 Dec 2026 10:02:26 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TPYP295CA0026.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:a::20) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <b6549518-211d-4780-9f73-410e81a035ee@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OSCPR01MB15814:EE_
X-MS-Office365-Filtering-Correlation-Id: aba41576-ec1b-4fb5-8b85-08df5cee0796
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|55001999006|24021099003|25010399006|51005399006|19110799012|5072599009|22091999003|6090799003|23021999003|8060799015|25031999004|24121999003|12121999013|15080799012|1602099012|40105399003|4302099013|10035399007|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?N3RkcnlabnlHdGc4bU5vU0lzMjVDeDJkSzhOcVlleGhWU2VMRTV0ZGFjQ3Nk?=
 =?utf-8?B?TVhGWHB5eWQ3THQ0alpGTlRaN3NtaUd6dlE5Y3M3NVh6cWpsdzBlOWtpN3Y0?=
 =?utf-8?B?OWN0MFJRUldVOVJmNmJmMWNlMWdGVVg5Um1SbmZzRDFJQWhoL1dUZmhDRlhk?=
 =?utf-8?B?cnF3T3JCTGg1c09yQVpremJOaEh6ZndVZDMyZVUvMjRmNmlIWlhEa3dyZHJ5?=
 =?utf-8?B?N2JST3VITGhiQkVQdVBFTDRoRnJoNjRmdVkvNnB3SlZIYmlRRVgwZXMrZFJX?=
 =?utf-8?B?YVVsUFd2UHU1NjkvWkR5azJxKzA0SUhyV0VzZk8yRGozTFZNMzNUWHNKVGtB?=
 =?utf-8?B?YmxzSmFsOXJvalJhS1Z5RjdwNEdJRVlTUkJSY0xhbjdMVDI2ZGR4bVp6L0xR?=
 =?utf-8?B?L2l6bEwxSXFJNjNaUVl1bURKRHViYnA5dDNLS0c0VW9wY3VKMkV5UytleVVy?=
 =?utf-8?B?QlF0RUs1VnBZK3daaFFYK1Z5QVc1Y0g3eHJsM1lWZWJ1Tm9aRU83T2J0WERB?=
 =?utf-8?B?UHRjNUg4R0x5YXJCSlEyMXZxdGhuSERhVjhBMXZ5dU9oYkF3bE1iNTBQNCtH?=
 =?utf-8?B?R042SUR6ZnZYb2F3dkE2eHF5RTVxQUhvQjV6WHVxNUxkS0lWY1ZENUFuV2pZ?=
 =?utf-8?B?ZGhGYWVkTlU5RU4vN21VekQ5TmsxUFlRMStLVEYweXJZWC9vcE1PNjdlOXZt?=
 =?utf-8?B?M01WcXgydm15eXhBeXRGWWN1U2JleXVCTjRzdDNYS2ZNaEwyOGlldk5WUjlD?=
 =?utf-8?B?aHNSeFRZT0JFYi94RkdqT2dkYk9qRHZkemExeEwrMVUxek9kUWVUTmlGMTlq?=
 =?utf-8?B?amZXa0RGYlFLdmovK2IzOGxpSWxJbE4vMkp6N3RmQlpFczBxcVIzK2VkNk5r?=
 =?utf-8?B?aVljWEdnQ0pQL0M3d2c4SHc0eG1JeEVSbmJ0Zkh3WnhML252aVlLT0xraHF4?=
 =?utf-8?B?YkJ3eUFHTDVJVG5DV1JHRHoxbXh0SWRiRituSW5GK2Fuc0lRblhIZ2h2MXNK?=
 =?utf-8?B?bUNVWEdGYktJcnkrc3dvaVpYZnF2b0piaVdDZXNHRFIrdnBFTGlSV1dJeVlZ?=
 =?utf-8?B?QU4xZEJLcmwrVVF5K1BGd2kxeENvYVpFREpuOEcwQWxhRVJmVGxsY2syQm9K?=
 =?utf-8?B?T2NYekNCVjNFZUs3b3FNaGF6WVBsVHhtZ2hJVG0yZERMdGNHUHk1Y0k3VkQ2?=
 =?utf-8?B?RWJqQW5CaXcrYmtHZ2pJRHhMZS9qVk1oZEx0MlNWMTNoR3VVVDlTTjNaSklL?=
 =?utf-8?B?b0szQlgvN3h6RlZuTFBocHIvRjhHSGZBVm5lVkY5a1JzZVg1UXpCVTRSc0xK?=
 =?utf-8?B?SExvZ3BjdWJVL3U5a0l5bjl1RFpFQ09WZDc5THNHSGtwUlZGdU5Jdlk2cHU1?=
 =?utf-8?B?MlZvN2haZXh0M0ZkOE40VG9GSGkydThhNm9SRE04TUdHYWROT0dPOUJJVEI1?=
 =?utf-8?B?emhTNU5OVkUrTFMwZjd0SjNNSGhZQlNTd0dhLzliaWYvWXg3TTJGeUVoYWx4?=
 =?utf-8?B?NmRUTDg0cnh0K25RK0pWRUIvWjNjNE5DbjNBYUlyTUVZQnkwK2cwcFFwbUVp?=
 =?utf-8?B?YWxQVC83cDVFdkdkVnI5UXQzb2RKdURmSHplNis2NjBrem5sbUUyOHYrZHRI?=
 =?utf-8?Q?mNxqi7mtiQXOeKEaEXuNWxiSyJ+wEhpATX0ZQvJGlOlM=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZVc3NGNqR3FhQktkL0Vsa283NFRLTmlnd1NSU3hnSDhZaUYwYlpvRW5iRmw4?=
 =?utf-8?B?SzhBb3BoV1kyQnh6RFdLZ2FQZ0NialNyT2tlTzg1c1FlQ1NvOVJ3NDIza1Fx?=
 =?utf-8?B?bFVrQVV5VTRjY3JLNk5zdzNlNFZEVkhWSVJWajM3c1VGQ2JSWmhySmlITHk4?=
 =?utf-8?B?WDA0SHpPT1pLZTZONGFHcitBekt6SjloeTFpakhDTXI1ZDlDUFZkZnU4TGdZ?=
 =?utf-8?B?NFl6Z09zSlkxZU5hcm9xQjNyWTZBT1NFWXdoRFFDN2J0cTFUQ3Fqc2lsNzZ2?=
 =?utf-8?B?c05TZ2hOaERiOVZlVXNURE5ta2l3NzNDMHdNelBtRmVuVmt3ZkV1N0t3akQ4?=
 =?utf-8?B?aFhKSkRrMWIvMVd0UDVkUUxCOEQxSmo5TEpGdi94OWtoelZsVzVpcStiVkxs?=
 =?utf-8?B?ZXhlYkRYNG82MWRrM05vdkpnZmJhWTNNUWNkVHlkdDAvRHRncDJ4WncwQTNv?=
 =?utf-8?B?L2UvRFNMWldyL1pYcjUvRjNOSlA0K1REYTEyYUpQNzdBeVpGM21lUm4wemxQ?=
 =?utf-8?B?dkpRbnNCY1p2OXRaNEtHYTZZMnFIVG51aFc3KzR0V2hKSjhqMDZEUFRJVm56?=
 =?utf-8?B?cW0yRGpVQS83cDNkSEpic04va3hVU3IzdER3YVIzb3I4YXIxdnJuQXJMUzR6?=
 =?utf-8?B?Q3VITHArZkc3RC9vQ2gzb21RNEswZVRQclZRN3BOdU1TRGFTYjNWRXA1dkN3?=
 =?utf-8?B?V2tacWhJNFdOR3RrS1pTMHNXRUlQNG8yd3lSeW9GSUhWcFpiTHFXODJxZXkr?=
 =?utf-8?B?aGliMHNsd05jS3l2VFpNUGMzUWNUbEpHVEtDbGtiNXppWi82bSs0aFFJWkVs?=
 =?utf-8?B?cmRFY2oxeXpqRWlBb1YvNEcvZ1RVeGxlRnprVElIRXFqRG1xaVFBZzR2NmZl?=
 =?utf-8?B?OGlWWDQxUHhTanNGM1lackRmbi8zK2xQLzhnVCtyNmxQVWhUNXM5THh1ejhG?=
 =?utf-8?B?Q0dDYm8wa2ZGdTB0ekd4dkFsYzAyK1NuM1R5WmJQbG5qcXBmeVN1ZHhMUVV0?=
 =?utf-8?B?Vit1T1R1YitaNHJBYlFOQWFlUTV4U1hVZVVINVVEOEJubklPeFpXbnVsOW5l?=
 =?utf-8?B?U3NBemF0U0FOQ0hNRzZxb0ltaTZ0NzNOSjUrRXBuWFdkL2lmODJwZ2tYaUZl?=
 =?utf-8?B?SW9Sb1hJdlN5NGN4TXBmaHV1NTl0eGtSckVSZmJWUHhTQ0xtMFpqRVQ5b3dy?=
 =?utf-8?B?elJuemE4blNEOUNDS1VlMWRLS0lnOUZyanExbThQT3AxTGdTVEVsbExkNzJN?=
 =?utf-8?B?OUJJOGZDUmV3a2duZkI2cWJwaTgwMlIzNkwxWjVOMjRCYXVpSTkrUlRBOWR1?=
 =?utf-8?B?UkRsVjM3QVE2TS9SdU90UWRBSE1aTHI4Z0xuZnJrQVFGUnM3b2hUUEVXZ1lw?=
 =?utf-8?B?bkh2a3ROcWIvdFhjSGtUUGlibzRMODJpdldIUlNpM0dqbllob0IyWWlYR1Vm?=
 =?utf-8?B?VndUTHZKK0FhL2RxMm84TVNYc3l5eEJkMEszOEJaMUFJUU5BcTZnRFVDL0xj?=
 =?utf-8?B?eXRXbmYyMXFDOXpRRjlyMllKTmF5RU0zb0VQYldOdHJBRldiNVJLQjJvTHo3?=
 =?utf-8?B?cmlqTlZVeE9rUFNTaGcvSlE2STNuaWhCL1VVRUhYNndDeFVXNHZoQngxZWNp?=
 =?utf-8?B?ODBIallXc2JSV3lOcGRXYXF5a3hENUpFUENacE5hT2Y3UXJCSEhwMTFWeE93?=
 =?utf-8?B?bzJSalhkUm5pM2dqZFc5ODhiRnpDY29IRUltWExOWlc3bGplSXJXM1pXdHhQ?=
 =?utf-8?B?WldZN1VPY1lsc0twOSs2bWRqMzV2OVB6alpwalNMTUl1a1RqWlB6UVVCZXVV?=
 =?utf-8?B?WVpCUU0yYUdUNm1Qdndoa3Y3YmJ5QzNtdm5YK25WSzhDcTRzVmt1U1ZlbDlR?=
 =?utf-8?B?elJ4akczcFY4aGt2dm9CRlp6RTR3MC8yejcvZWFJeVY3Tnc9PQ==?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: aba41576-ec1b-4fb5-8b85-08df5cee0796
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:02:31.2850
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB15814

> On 261217 06:18, Jiaming Fan wrote:
> > I don't understand what this fix does.
> >
> > is it simply fixing a return value that no one is receiving?
> >
> > maybe this cannot be a bugfix and carry `Fixes` ?
> >
> I agree, this patch is no good. After spending more time with
> log_write_hva() I have more questions than answers.
>
> The function is passed a HVA range as hva and len and its job is to call
> log_write() for corresponding GPA ranges.
>
> The outer loop, at the end of each iteration, increments hva and
> decrements len by the same amount.
> Then it does the next iteration on the resulting, now smaller, HVA range
> - a "tail" of the previous range.
> This continues until len drops to 0.
>
> Inside each iteration, an inner loop walks a list of HVA ranges
> umem->list and, for each, intersects it with the above (hva, len) range,
> then translates the intersection to a GPA range and calls log_write() on
> it. This part I understand.
>
> But I don't understand the purpose of the outer loop - why do we need to
> iterate on an ever-shrinking HVA range?
There ?

MST requested that, and v4 added the loop:

https://lore.kernel.org/all/20190114125357-mutt-send-email-mst@kernel.org/
https://lore.kernel.org/all/20190116085442.3836-1-jasowang@redhat.com/
> Wouldn't the very first iteration already call log_write() for every
> existing intersection and completely finish the work already?
>
> Another question - what, if anything, needs to be done if intersections
> with umem->list don't completely cover the HVA range passed to the
> function? Right now it returns -EFAULT only when absolutely no
> intersections exist, otherwise it just silently processes whatever
> intersections exist.
>
>
