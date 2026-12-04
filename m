Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796400027;
	b=CRt/kBcfTgpf9jNLEchX3sqABK/vfta7RmtvKRQEA9Y7s2G63tIqmezHW/pq93Ab/rm1
	 nmst64+Lsan0uonIYG/KjDST1xvhMjperxXWmO24k6w2HI0W/VVwBgqRxRq5YW11+9wTE
	 Mk4uG0f+op15hAD5Zozeya/ekJEhx4wgYaLgvRAxFrRGYLR/VDIdHAKViPofVkMYPJ5ev
	 53Q2vmys9DUkz5CVyjBdexYbfv/fgT8veS8c5EjH/hXBQADqrUdj93eybpGS+WmxAYtiR
	 ESay0wYZtTjtI/5qMSbIa2WvYirRCwz0UE8EndwRa1NOhcKuR9GhMtGnnM+bVy+63zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400027;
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
	bh=cWh534IqrHrxMhrbo34+DGFwySQF4g2jR68RspAQeW4=;
	b=5JVGPwX0Z+wcVADAlwOU7k6f3jsLlGk7L8/DhCQsOGqjQKy+fhWwkuh5VeK0WV83GpIp
	 xNx5RaZiTAMdKO8wyGtyoMZgKv4BVRFY2m58lDzKC/Clwc4I57GlYlsGnucAoo99DHwQn
	 URcHjfU78g7RhLyDuY9Z2n4x7D5iPTbpmZ7jkZ8kCMyDuAw8FrQC+QRvof9UP6Uqdy3aD
	 a7UYDSUwWN8oRHrk4NvLo8GinpYGCzlyRi4a65WxZyIUMx0U/4BlIUllwLggnR/urkqeM
	 WDLMwo8CqITYCJ/r83NF4+Qitcyga4LVRJB466eME72L+W6cUOsVZj1PWMwP8G19S5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=iSpNn3fX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.18
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010018.outbound.protection.outlook.com [52.103.43.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E6AD606A335
	for <virtualization@lists.linux.dev>; Fri,  4 Dec 2026 16:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E6AD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=iSpNn3fX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nbgVmPWFJaZ/MYAeXihQix38QMpDpW9446x6THsVSLIpAezgku/argit0Jjt8SB6pLXiuVwiP8LTDmln5EdvE2EwSZ/OT6zXhD+dYvYNex0I6iBI7A4YEbI5rSypIhMwVwHA6V46xjZ+i93R9AEcjHyox+WigiRCaz+n84WdAdHU02v6x+a/HWC4OUzB9AnJLdmkatKlbPpYhdvzwbGjkcXwBtUbgsgSI4S4hkHNfjmcbyJ6cBJhqN1DAbezTIgHdO0ajXhS3PtP8C/bx+g7rqY9Psvulhum+qEMGy2M46I/NfBTvx9jr5fam+tmFxOfqvblc+mr+oQw5EBEpB/kqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cWh534IqrHrxMhrbo34+DGFwySQF4g2jR68RspAQeW4=;
 b=trmWlOM3NL3S41LKrXkEjnb4+CjTGFABQ5FnbUlUeyfj014Hf4amp4BG2djHTLO3IljlxbBFRnR8zvvqgpfroq3Y6rLCuR6MX9+VIzHk5nMfGbTRWE+Gevxrd+/qQdN8D6zJ2tnHaRT9IQsfrxk2ErAoOfU30HbjDc19qTYVXjFI6nGGK6pLJhy6S3bh1/T2D4CsQXixFVwqeLzV2jgRJJZVVfidGV0ZiPAtiJmgBjlwZbnvSsi1rz/Fj7RVxPzIPKhCo2offqVqKQnHdb5RaJt5axFJtt7wA1diSdFRp2cO8Q6z+/WmcDU5D12VCa072LHaKI+b4mUSN92APUd88g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cWh534IqrHrxMhrbo34+DGFwySQF4g2jR68RspAQeW4=;
 b=iSpNn3fXggOTcSX+GfhefHLFi9G6FtrTav3ZahgbhQtJFov/94R/tfpHSd+AwnNw01HSE9bdrISVCtChBCt61wL7e8/9JppRJli4nBkOD3yZ9+BswGj6nkvyhx+p9uQJp2YDVlcP1VBNexyyVZlY1rYCnEHeab0gy96mppxiLkhj+DUuMpe3X5USFEQT1wfngFa3b659ZOY4TxghRcG9yJ3MYLteV0ZBXgrdnjcOP8fGKMuXbo3FO5GT9LyPegVAdmPoBJHBEnOz/t5GikVbmaV4+jIPyEWkWsy1qrUIlCbmTshctsYkQGIupy8z/pvd7Y6c51LCO0kdnpZVQSS1Bg==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TYCPR01MB7162.jpnprd01.prod.outlook.com (2603:1096:400:f3::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 16:00:21 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 16:00:21 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH_v2]_vhost=5Ftask:_avoid_hanging_in_vhos?=
	=?us-ascii?Q?t=5Ftask=5Fstop()_when_worker_is_frozen?=
Message-ID:
 <OS3PR01MB10251EF072799F9E5597ABCB0E74A2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Prabhakar Reddy K" <k.prabhakarr84@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	"Jason Wang" <jasowang@gmail.com>, "=?utf-8?Q?Eugenio_P=C3=A9rez?="
	<eperezma@redhat.com>, 
	<virtualization@lists.linux.dev>, <kvm@vger.kernel.org>
In-Reply-To: <OS3PR01MB10251E244CB22801F00AA0942E74A2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <OS3PR01MB10251E244CB22801F00AA0942E74A2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Date: Fri, 4 Dec 2026 16:00:11 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TP0P295CA0002.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::15) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <a9996d7a-6318-4fcb-a7dd-3099fb23110e@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TYCPR01MB7162:EE_
X-MS-Office365-Filtering-Correlation-Id: bcd895e7-b20b-41a0-0536-08df521fb313
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|55001999006|25010399006|19110799012|8060799015|51005399006|22091999003|25031999004|15080799012|24121999003|6090799003|23021999003|5072599009|18061999006|40105399003|3412199025|440099028;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?aW1XVE85bzArZ1RvSVdVdXh5NGs2VGZLUjU5azNoUUUveG50bmxJWVlQMGhz?=
 =?utf-8?B?TlNaTktVTTFkVHVQZGV1SE8yRE1XcWc2bkZoVmlTeHhGQlFucmhQZzlHczlz?=
 =?utf-8?B?WThRcGZrNW0vTmpBbUhZM2M4d0lTYURUeS9VTmlVOWE3aENYVmpMUFU2eGFu?=
 =?utf-8?B?eFpPdVBzaDJhVzhBdEhHU2dSM3hrTmFVRmZtb3hSREptd2pWNzhSY0FIeWtW?=
 =?utf-8?B?M2JHdHU1d3M3cjk4dkxlOHZkUks3V2pWbU9CNC9HeXR2YTNVZlNpaHRvaDlw?=
 =?utf-8?B?L0FqL3E1Q1J5WU5iMi9nU3pyRy9seSthMzNjREZBdUJ4djZBbGhZU1JsRWcz?=
 =?utf-8?B?VlpLRnphS0tLekJidlVBMUp6czBjSTE3VXdLellPenBxODJyakJ5VVRBYkV3?=
 =?utf-8?B?WEFmdDAzQVg4MlZmLytKWDdobG5FWVZ0TkZXYnB6UTBOMzg1b2hubzhpSk1D?=
 =?utf-8?B?SEx0MkdsbW5yRnJPVnFuWmVQUzFHSnJLNno3Q1RoZFp3WlBNOGRqV0FOZ0dI?=
 =?utf-8?B?Sm1RbnU5bC9LR3JKTEdGYkxEZWswNGY3a1VCYVNySm9kTzJUL2l0WnZuaUZy?=
 =?utf-8?B?eng4QUpVMjh5Sm1wa3lvRTRPZHVZc3Y4S0xpZVFvQzZQeS94TnNwRVg2Z2lF?=
 =?utf-8?B?aVdTYnEvbGkrQ002dUZEVnRNYkNPWGFkY3Z0QmZEN0hscUl5MVF2OTQweGZ6?=
 =?utf-8?B?QmhHZUZVaGJnMTAwTGpmTEgxWkZWcUxMZlNsQjVSUG1kc1VPcmlaS3dENGpL?=
 =?utf-8?B?eXVLblkxMnpqUGFwN3UyU0FuMU9HWXBPVWpyZ2g1M1pWUDlNOG5DNTN3TnNs?=
 =?utf-8?B?QmVKb1lpVjJuTXVsUWpYU3MxbHhqc2hPZFhmelFRTWFZU3kvY0owM1ZhOHpz?=
 =?utf-8?B?ZG81Z3ZkcTZLbEJsaDVKa2IxTUF5MnFjTDI1NzVZZkFCRTNVVXJvQTRoY2Vj?=
 =?utf-8?B?bFlHMU1wemUvdFNHTHdrWEhHSjlyKzZNRm5yL1hUc0lWd0M1dFY0RkNvR2Vh?=
 =?utf-8?B?TDdIbGhnanBoN3lFa3hnTEZKbllpd1FHYStZaFFKSThUam1UdVV4VStvak9N?=
 =?utf-8?B?TDBGbXNJWFpmcUtTaXovTWM4cUNLRThwNHQ5TEpBUE56aFphSkJqQjZQRFFx?=
 =?utf-8?B?azg1c29VUnErci9yUmtKS0RSb09TS1Jva2dlK3Ewekp0bjNzR09MSEU5N25z?=
 =?utf-8?B?emJjZDVpcEcyczl5SWw3NEdoNTB6Lzh1T2Q3bkQ0TUFIY09xUWVZdFJtWmpo?=
 =?utf-8?B?WmRKV1ZMdkZQeHNtSE5HYUUzaEdzZHl4UHhRUWR3NitPMEhUNWFqZ01hQVBF?=
 =?utf-8?B?ZjFEVW1xdytlaTlnQm5zckY1NXE0bTV2dHd6b00vaXY2WU9Sbm4rKzBrZTN1?=
 =?utf-8?B?K0hvYUM2MTVNdndrVWpENnlsWG1rZUxIUk81Zm1jOStGM0ttNFFzUyswWDlW?=
 =?utf-8?B?eFR0NmMxNTNpOVQramY5WlVXd0xrVHNxRUlaY0pVSGdCT3M0WWxyZ0pZL1VY?=
 =?utf-8?Q?+WrCOe1RB+429V+M3E6OCDh0Xhl?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SjhjQ25TaTFiVXh0aGRHd21XLzJnOVZEV3ZQNEdFcXpDejhoSmljY01WSlB1?=
 =?utf-8?B?SnF6aVpHZytKaWxoN012Z0o1WGZLemx3bVUrN05RN0FSV09UaExLOWJPOFB4?=
 =?utf-8?B?MXdoMU9Od0hxNkZzcTNpWWJZWkhFQWNzZ0xPUllpOXM3U2xISkJITHhvMHlG?=
 =?utf-8?B?UHI5RTFoWWNzQUhzbHA3VFR4NXRoSFdVbWFMa3Q5ZSttdys5ZmdlbFcxTktY?=
 =?utf-8?B?dEJJZ2FBaDdsOERSOW9WdnR2NFpHZ25tVlJKcjh5TVNmLzRod3JLN3pnaTcx?=
 =?utf-8?B?V2NBdzB5c0o5MDR0SFY2TS9rRzZ0NTN1N05kRjdQMVdwMFMvdVA4YTdZOG5Z?=
 =?utf-8?B?S0FONk8wbGYxQXpWMHp1RmVzaUNtZHV6QkZhYzNvL3lhT25WMkpHaTB1RUla?=
 =?utf-8?B?Z3BOdDhLaHMvdzFqUElOc2p1RDRoRmlQQ3A5ci9OR0x3ZlQ3WDBWeklNUm42?=
 =?utf-8?B?bkl4Mnk0SE9EcUx3THJHczF4Y2xtRzcwSUsyejZwLzZIcGU1bGk3WU1ZLytz?=
 =?utf-8?B?a1JKQ2F4U2g0TGpPbWRYWTgzTWhGZnpGR2hDMlJFOE1IM1lOZlNrN2NyeGF4?=
 =?utf-8?B?VlJzemExNk8zY0ZoSkh0WmlWSTZya3dxdWhPMTNYVnVvUUdVMVR5Y0VjNUl3?=
 =?utf-8?B?SE1jTWZLMllnMm44bkF0elpUak5FdVZpa2xaL3dTTFQxRWNnSXdaNC9RRklU?=
 =?utf-8?B?T3l6REo2K2pDVnZNeVR5ekhrcktVZkFFSHU3aCtKN1pRSUs1U3Y5RnhySHBh?=
 =?utf-8?B?VmtKR2w4UTdVcWF1bklpTmlzRFNJRFNMMktxMUJINndpQVRGVEExc3MxRm1O?=
 =?utf-8?B?d2RvNHc3VHN2VFhpL2NWSE5IcEhoZjBmY0lUeTJvQXF4d0lac3RJYUVPTjR6?=
 =?utf-8?B?cXc0OTBzWnJCNEw2TlQ2TzR2TUkwN2Y5OHpEUnVVS3FDd04xODFDSlpwZHJK?=
 =?utf-8?B?dGNxbGNpQkdwOWU4cUhzWUhldElRT3UxdllKN1hQbVBSRlA0WGxTUTZaVlhS?=
 =?utf-8?B?WVdaeEI4ejBwcHBPRFNENEZ5QUVJcWRYdGRiZVBRZVJadGdCQWM4c3B4UkxQ?=
 =?utf-8?B?RVRvdDFGR29hVGRmSEJvUXE1MTBnSFJFZ2ZhVmxlb2FMYWE3WnVLT0M1bWNx?=
 =?utf-8?B?SHVmTXZ5VE83bTJURUFseDBDNGN0T1BzRUk4Mk5FaEU5U3NNRWlacWFPVjIv?=
 =?utf-8?B?a3l6eVVJNysxeDF4KzcwZ0JYVlBjTWFRTHJsdVlEaUIrOEZwQ0pKcFN6RlNj?=
 =?utf-8?B?YWNRV09zbDZsN1dXWkpyVUVJOHc0NDU4VnhyREJTRG90ZjZPSTQ5Z0I4Qm0w?=
 =?utf-8?B?cDRVWmZJUEhLZW1YWExBbmU3cFdvK0had1I5T1pNRVdTcGNWNXZBNmdya3Vp?=
 =?utf-8?B?ZWtic2NheGJFbEJFOWJLN2tab2RPRWxYeFBEQzhHT3dPQUxJaVJJcUxVNzBl?=
 =?utf-8?B?ek9OVHlmV1U3ZTlxVHZxTk4wZXluMnVjK3lrcFp4aXpORHo4cUFORHRzSisx?=
 =?utf-8?B?NmxiS1FVZm52YkNpVVB0dGRLbjJUMWRxTE9KQlVWMXZNQ0FJRXdDWlYrSE5x?=
 =?utf-8?B?aG5GaldWR25TYTUyMHBjZmVoUTdOWXlrRVZJSnRiYVBLRjVJb1FtZFdNVmtS?=
 =?utf-8?B?bEViaFBIeFpxWXUyc3RjNnFRSEJVQmcwbmJyVjVSY1hwajlxWjJnVzFZenNk?=
 =?utf-8?B?Z0xva2J5Zi91NFB1WGlNNHN6Mk1YTGhlMWhOK2VpQjEzY3lGNnRnVFhzRWVM?=
 =?utf-8?B?YVZ2RTJ3VVFRNHBUSGFtWm5zS1UwVDJua2Y1SXdYbDV5bkEwRnU2OU84M3JT?=
 =?utf-8?B?c3dpeWZnZlJ1Q0x5aCtIWUx3S0ltVk51blFicUh4aU5KT3pwT2FVZXNZaDlX?=
 =?utf-8?B?UE1wdHhYbXBKanc1ZDhtanVId29kVWRzVHBESFhzVEVMTWc9PQ==?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: bcd895e7-b20b-41a0-0536-08df521fb313
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:00:21.3801
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB7162

Maybe we can just use two refs here, one for the owner and one for the
worker. Each side drops its own ref when done, and the last one
frees vtsk.

Your IN_SIGNAL logic can stay as is. We only need to do the refcounting
at create/stop/exit, so no extra cost in the hot path.

	vhost_task_stop():
		...
		mutex_unlock(&vtsk->exit_mutex);
		if (!in_signal)
			wait_for_completion(&vtsk->exited);
		vhost_task_put(vtsk);

	vhost_task_fn(), sees STOP after get_signal():
		mutex_unlock(&vtsk->exit_mutex);
		vhost_task_put(vtsk);
		do_exit(0);

	vhost_task_fn(), normal exit:
		complete(&vtsk->exited);
		vhost_task_put(vtsk);
		do_exit(0);

I tried this with the same delays. The worker still gets the mutex
in that window, but no more KASAN reports.

Actually, this is not my idea. io_uring had a similar problem before
and fixed it this way, see 360395e8dbf9 ("io_uring/sqpoll: don't wait
for the thread to exit").

