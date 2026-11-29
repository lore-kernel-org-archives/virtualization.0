Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795934073;
	b=HuUvrSs4OToGCYtdjrbKjR4T14Ep7WcAMASOuySxykpVsVpWNwdEoptIuElxnj+aJs3U
	 NG+GajCi1kce1YMVZkq5SdJp2Jg/LJb+txSsCVEztN/fWh8GqYSXv9sZkKxOLmEpuTfpb
	 zX03uK1cNlILMGb6ai1Ho/mLlK+w4K84/exVIkfzMCK0aTK3JhdFeKFKyYw1sKnQnDqjJ
	 9VwR/vZiaoQWZWwR/rjkrCi3wLk0+kRaBQGRN6hTyejwbkeDczFatMm5Bh+QgfE87Hpcj
	 u4bZJkBQBpF/g8YCVAWHW10GHcpf9KNp/yu+jrvnfbRBoidfPeWbCsq4Ki+6WXtJmqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795934073;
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
	bh=WP++1qz5XZqMhW5VsV+3JdsCJdbOs63VBHNum4vttJo=;
	b=Vc8q/ZOQ3i3aDdXGpnHJitWP9WlnOuKLaf7vpbxm1Zn+VoPZ9UK7G+n9lbfijOYtYbEF
	 eOVtAF9Iu5/DSp4CMjJDLd1pshJCNaIILJZ4uy0JlKY39yDrZLasNoSrm7SwMU+sioXeE
	 Bh94L7Ap3BRfFKAVzUnhZVE1GipvJ5G+/1WOndtWF9t8Mst2MKMVp1xaWFJtiFQ17Cqy2
	 uyLr6vM+Iw1wgrNd53Xv4kmJmcN9zxLOhf+lBq4K1tmzeUro5UbvS01BzDNW9Qz48hSZu
	 7Nc/6E+iu0+ige/nHWGUJZo0qZOjUHxUagO7GxHAx8HIgwejKCBqj9xpw5a106dDgiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=CkJJQuUD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.26
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011026.outbound.protection.outlook.com [52.103.66.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E940606A329
	for <virtualization@lists.linux.dev>; Sun, 29 Nov 2026 06:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E940606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=CkJJQuUD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T843c4TLzfVbSL/SqNxygiDhmxizioG2R6IMBz9I2TKOeAB7iqRHSYLzfGGjKBQfo4wBD6LS0VqB4v1zTLX3cfPtwRZdPsO9O1NRd05nyRxB+nUW7JbiDyPeG+YxSjkzLCresoAtC6+Ibue+7LdhPoGxqoHJQD9dg6NPnwVPtMC4DMs9q1bBUGaxSWKpLcoZXADzMYjd9Rqwz9C77LTR7UxxNFQawX0upUc5mwFMmeo2uAhuURt/AP1Ttkp9+i9VHzhMaZRtMXI1/SDIdzaR/6T1nR5lo/CJvoS7/IHYN02QRSqUbRgnVKg6g2f9rky/aGH6Lqlty2GoG+BphhExXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WP++1qz5XZqMhW5VsV+3JdsCJdbOs63VBHNum4vttJo=;
 b=CEYk/RVegEljCtBpKX1fRN75RP4Er/w2aVNYGIomeLReCy3kqz1na7x2/xdtlAx/0t8s6rMqxGeBn1OySt9etMPYRZoi5Pf3zXW1adAxgtgx46/FT+Je5269o1vfLvADcap7rDHsYZn7YOQYUVmxtWiHJ5WgNI5umEjHokhK2bVe6LaXmQv6cV41SAwwiS1CM6W0FvkF9dwvcGKW5dAD08+g1c4VUcWZz93YSvHmpToXjX2sHlFx541HieiCkCtl9ufPYaIAkr1ZOpf+MzYNhZihOu8zc1obQ6OVYxIVH4zRe6rRJT/9vcqPZ7UjW+xZAjkBxywZWeBhYuIn37Pdrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WP++1qz5XZqMhW5VsV+3JdsCJdbOs63VBHNum4vttJo=;
 b=CkJJQuUDZgDCVJfl8Sdj0vYw3DYS7+4nH+F3Vvd0V+IJyQDyNBFsVsiD1NhKFFv50yTgk47DNF/UwBbOpWRnG3vETKNtjNV0IsFSNgERENiAEPXP6fQwuNTEWQom9EDqA7OKx5lbNFdFxDwdvTvaAmAp9Pt8ZwmkKL+RHaDEvCFIeFtG4FBckWxs+My5JHwzopab6gYeqdTE0deu5Gk2ohWAJ8TENoqS6aNrEGMLZAVcrL0/9ecBZWjgJu1sIk3m38TmnO89j+df8BbVDM7qTrdA3VvAowWYpgXDwKu0PsnWSIUuKBswie5hKcgGht6NFq9RmRVgpMjYshYFnz6atg==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OSCPR01MB12914.jpnprd01.prod.outlook.com (2603:1096:604:33a::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 06:34:28 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%4]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 06:34:28 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH net 1/2] vsock: preserve receive timeout across partial reads
Message-ID:
 <OS3PR01MB102513A9BA6893E852C05D42FE74F2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>
Cc: "Ruide Cao" <caoruide123@gmail.com>, "Ren Wei" <weir@nebusec.ai>, 
	"Stefano Garzarella" <sgarzare@redhat.com>
In-Reply-To: <e8c2a7015710acbd5fb1832fd03659414465a399.1795587333.git.caoruide123@gmail.com>
References: <e8c2a7015710acbd5fb1832fd03659414465a399.1795587333.git.caoruide123@gmail.com>
Date: Sun, 29 Nov 2026 06:34:21 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TP0P295CA0021.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:5::12) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <24d7df9f-3231-4349-9da0-d006d0c5c508@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OSCPR01MB12914:EE_
X-MS-Office365-Filtering-Correlation-Id: d44e4e28-8145-4dba-4a9b-08df4de2d143
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|15080799012|5072599009|24121999003|22091999003|6090799003|23021999003|8022599003|25010399006|25031999004|19110799012|8060799015|24021099003|55001999006|3412199025|440099028|3071699003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?ZGpQRzZvcWdNc1BoS2NCWno1QUlkbTNMUjBVQVBaeFdqb3Rpbk1jYStFais0?=
 =?utf-8?B?Y2F1YzFhSFcrYTJFdFZ1UDNMTlNzcmZxdEVZQklqVnA1dHlpWjkyZWUwdmxZ?=
 =?utf-8?B?TGV6bVVSWjNVczB4b290QTIzZ0ZJTzhUaU9UMTlUaEgxSFduLzBFOHZ5VlM2?=
 =?utf-8?B?TWF1bVRlTUREVkNmeWx1MCt3QnNVWElXbVp0VWJXMTl3VUdzTlRhdkdDaWZV?=
 =?utf-8?B?ZjFIS1AyTUoreW9aR1JHZ0FHTWVDNlRzV0ZrUHBHeHdWWjNSZHh0K0NDUk1F?=
 =?utf-8?B?MWZHWGpqQnE4N2FPYjl5aXVmOS81alhIdEZveVVZaE5semJmV0xWQUEwQlVU?=
 =?utf-8?B?d1FhM0c0bVlTTFVkV0FHTkFiV0NicUorbmh3UEExNHdYQWoyODFjblQ2eThV?=
 =?utf-8?B?bTY0OUpXeVlxQjJYaE9NMXgvQk91S00rSkIzVUhoanczd05OSU5Dc09VMkJE?=
 =?utf-8?B?V1VyaUJ4cXFKM0UvNHZFKzZUSDNzT1NDNUNDWWtQWEg0TlVnOHN5OGFQRkl1?=
 =?utf-8?B?RmpCcUdwR3p2OGVMeFVibmRVMkhxTDdpMFJ0ZVhGOVhNcStHWi9xWXdDZEpW?=
 =?utf-8?B?a1U1SWdPMzZIYWlDdnQ1SGJvK2xpOFFaN1NJRWo5TElaZU14RDFiMVdqYkFO?=
 =?utf-8?B?azQvNlcvYWtkQ3BQVUFJeHdGYlRqSi9OZjRubHhJRFZrSXdQRmE5akFGMko2?=
 =?utf-8?B?a0VvSFZUWWR6Uk56bG9QUElnQ2V3UmZpL0toQm9oNFBxSGc1eFJyMnNpRzAw?=
 =?utf-8?B?NFZXYjU1TVZ3cmxCQXUrWTRlYkErNEppWjBRMmJCSnJuS25iMUU4eU1XaDcw?=
 =?utf-8?B?T0diamttUkpGbXN3YW9hZURBVTMvbm5DejlSazVvT3dadytwVThNSHJ4S0pz?=
 =?utf-8?B?Uy9nV0NQa1ZVcUsvMVdUUnNEbUNlbWZJeEF6RnJYV1AvZm1nZTF3Zi9Pd201?=
 =?utf-8?B?TEI3c1AyTWdsbmdTVFU2cXhOb09rQ3I2N2lidytQZVJMc3JNd2x5T3lXcEg2?=
 =?utf-8?B?djhtdGtMVWR4eXRjbFRPSFh3Rzh4akJQQmpxTDIxOXdOc0YwdHg2ZFJZbWxm?=
 =?utf-8?B?Vmt3TXN3ZkpDSUFzZnlzd2RxZ0oxdVlmWEkvd3I2TnVyNHRkdkZoVUp3VG1B?=
 =?utf-8?B?bkZQQklkM3gvcXFMOXhudEJuRVcrZHJmMDl4cVhuVENyRHFuLzVzUzgwaHBP?=
 =?utf-8?B?eTdueXNDYXZHWGVpOUxjR1lLL21YcWV6NWJsZ2lJbVg4dkljSXVTSVZLaXVp?=
 =?utf-8?B?Y1dUUGV6Z2x1REZEaEpVT29wbHEwT3dlZS9DMXNhaEdsK1JTR1FPbnlEUEtq?=
 =?utf-8?B?UWNtckVaMVoxWVNBVmFrK3NRajBaVzVZTGlnY1ZwUm42WVluMFhxMkx4azg3?=
 =?utf-8?B?alk3cWZKRk1QOUcyVnhJakE2UzlqcmFKVk1ZRktkR3Rka3VVamk2c2lQVWQ0?=
 =?utf-8?B?T29nL01QS3Bkd0NLdmg4eXNMTjBjYWI1MEpUQXl3PT0=?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dmVuRndWcXRtR203em5Edkd6TThqSVBESFpLQTBWWXZKSjVWazFHNjlVem5U?=
 =?utf-8?B?M0NaYXJuRGp3OGpEeWVPSUE5RVNJTHFWNkhRS2VrM0FOYlllbUpOWmRnVnYz?=
 =?utf-8?B?bkNxVVNhS0YxbWVBc25RSVI5bS8xNDFtZ0tENnJpalRRY0ZwNkh0QW1xbXBw?=
 =?utf-8?B?aDFDQk1pYVQ1MmtscHVHUGxXblNPV0xnNzFZZHBVQlM4cFJYRmdsUmxicU14?=
 =?utf-8?B?TFZvbEdpejY1Rkw3T2F5UVRqdDVHeWk4OUF2SFdSazhvRVphNzBpNzJtZTZ1?=
 =?utf-8?B?QnU0OEFlYTg5bjBKRUtLd2s0VTM1M3FSMi84cGsxTXhoeUxpVmprRTByK1FJ?=
 =?utf-8?B?S3RhbXdMSm56OUd6OTVCaE5HdjBRM0NzamNZY09iU1pqQ2lzeFpWOXpVRm40?=
 =?utf-8?B?dE82UWx0QmRCejd1K0E3dGk0dmwrSjd0QXN3SGZuUWZ0NUhjWW80TThKRTBE?=
 =?utf-8?B?WFJyNy9iejgxaks4bEsxTy9ZOHI3WnZ1NlNDam9tdWNZaWF2UjlndTRjTDVC?=
 =?utf-8?B?Y3J4QUdJMHlsbk1FM1U0d0Jxa1ViRjFyeHhaS0FuS2U1UFlpN0pOWXJBNUZE?=
 =?utf-8?B?N3ljanlYTjNwdDhkcVBHT2g0YWVQR3k0MHAwY2w3S2pkcE9IdC81RVVBWlkr?=
 =?utf-8?B?R1Y1cFlOaHVQYUpuWHIyUzB1K3ZPaDZRS0VKczhIcTVsM3U2clAwL2tqb0k5?=
 =?utf-8?B?WkZrSkwyeU5rRHNrTEJzdmkyOURJeGFHR3E2N2pjdHA4L013c2U5ODVMUzMv?=
 =?utf-8?B?SGZqT2NvSGYyRWNndTBCb2tEd2R1T0N0WlF1UUFacFBadTZrME45aGtSaFE4?=
 =?utf-8?B?dmZCbFV2b1prbmh6R2NOWXZqVU9XL3NuMnhuNGh4d1BNWjBNZ0dKYVlGVXBX?=
 =?utf-8?B?U1dzZ2o2dTV5YS94bHI5clo1OEs0MEkvTStaazFkK0hza3llbERHNFZYOWVU?=
 =?utf-8?B?TjZuSDlEMDR1TGNEU1dGUFZjbTFRMlNjcVRBWC9xQW05R1M5SjUyazU1MEsv?=
 =?utf-8?B?Uys3c2JsRTNZZFI3SnF4ZFpteWFIYXA4MVZUTXo2djJnc0gySk5LNjhDMU4r?=
 =?utf-8?B?dWFyeVo2Q3YyTDFjYVdCb09oTXFNVW9TNzRBblVsN29kT1praytrdWhodHFC?=
 =?utf-8?B?Q1BJdm9YMjQzZjBBdWJqdU5sY25UTUxzczRvbEh3QWd4eDkwamsxZkVCWDF4?=
 =?utf-8?B?VjJGRW4rcEJ1eVpnaFF5U0tXbVVScHJJSXIwQkcxa1NVbXdhVzVPME1hK0Q2?=
 =?utf-8?B?VjJ5TmQrbE1qVXo3Vkd3R3lZQWRWOFNJZHF5OVdZVjViUWRvdWxSSWhEdmhO?=
 =?utf-8?B?aXJyc3cvRm1ReW85NTFvTEhHcmJiUEhPM2hrVk4wem5KY21nSjFzeFNDL05Q?=
 =?utf-8?B?ZzlnWVhqdTZiWVF2a1liTG5PMkI2VFk0RHJva2lVcmpQY2U0dmZQS0s5YlR4?=
 =?utf-8?B?elJJY0VDeUx5cGVMaFRCb2tGaHV5QzYrM012c2d1SGJOSTdpSzVSR1ZLTHFr?=
 =?utf-8?B?ekVTdkJSMHZPWUxBemd5K1ZZUEN3NE5TMk84M0NkNTlrVGlhd1g5S1lXY3RM?=
 =?utf-8?B?M1kzd0pBbkh1WTVtM0hUUXZHM3FrRXJvdjF4MmxGbG14MzdpVTZPUStRQlkr?=
 =?utf-8?B?WW5hbVFhWFJ4cWk4Q2g1MGpxKzZBOSttMEZwMEZQUkpGb21oUnFTL1V0SkZE?=
 =?utf-8?B?TlI1WFRLU0Ywazc5Z0R2ZzFqbWNJRitxbnNjLzlQRUFBUWk0QjdodVc4b3M5?=
 =?utf-8?B?Q25LZmJGNnFUMWRZUjhBY2RoaFRvVUJqd2c2ZU11by83T3BVRWdJQ242bG1v?=
 =?utf-8?B?alFHRjgyeVVGUjE1aVVwMnAwR0RHTlE2ZmI2UTdkRkJ1OUU0L3YxWnFDTDdB?=
 =?utf-8?Q?G+HUbfMbq6xdj?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: d44e4e28-8145-4dba-4a9b-08df4de2d143
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 06:34:28.3159
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB12914

LGTM. this just restores what b3f7fd54881b dropped when it moved the
schedule_timeout() assignment into a helper taking timeout by value.

