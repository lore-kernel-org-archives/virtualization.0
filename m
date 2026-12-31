Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798715601;
	b=WaxTawxrQXHvvrdxG9fqK2AAjHF6IBocIEm0EenYSrJh8Glm7TEhcUIs8SNPEYEOsFSI
	 2qlnpB14s52wU+yR5i89mWuds1inLrSjcLh8DQevzsndtIywoo/wmg38SS6YdkFfQbQIp
	 +l7cF5532MTj0LP/0bLcbsZyNJK+WhCrineHRiqQ2KTFYiF3QjJ0eFkC7Nr/avHgMrq/R
	 +B+jEZoom8IDC3ecCWW4UT3bAvf5Z39fd0o+CEZOJm39MJ4KFITaVz0yrXvqGX+qNjNnj
	 uKivCO5D08m1PKg1pbwoMN07xrvcOQ14W/ExtjnAFtomR9RSbe2MdMo0UYu0cMv6C5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798715601;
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
	bh=YcrktZtIMV9FTy8/hS5oHlcoNSfZwag4wZFESCMQ8d8=;
	b=zQxynZdoY2+STSFEvOGUpknewe1WxjTkzC4JAPwk3o7gjcRJjlp0IICrPV6BjuOMJmx5
	 GvAHCKlLG/x2uaIwIIbgLrn5ymc4EzuNs4fnUlMVwWWyxRiEysHIXyY4r/phyGGMVt6/t
	 of9aXXFGZHZxEcVkf9dlKo61trsy4JTBjfTmnUYg36fACfc09Vgk3U2jm5jlhcCesIYQw
	 1WYrzJoWcJB+VJYNmAPVscq59ucEL90co1kD8cs1/tjskO0cE5rQEWT/eu2bUx0hss6dK
	 jYYJLizEVcCbLuyUd7N2pVVEhuCRomNHV4eHY5eG52j65yuoW6YirWxgGK609Rjg79g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=B4caWO6+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.2
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010002.outbound.protection.outlook.com [52.103.66.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BEF606A686
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 11:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20BEF606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=B4caWO6+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iYoSm/3a4UfM7SkOZamJLsXMk4vb58mk2ObIjBMJDgXvsazE6Wc+R2tsgXbsbx+huFACt+XydFuvRA88nu91VB88Mr47wlpB2+jYSeYsx9fcgmE4uSUokK31ink7D3RddsDcR77DbfxZHm+5QXmvdIlQNHKRaTMCWOc1mr/L0IXyUPjToLvFKL1eFFQoFwYtLrZWhaMY/34LftXTtnSfOu/Sll044Lgk/Bb10PfcjIQH0oCxCEWFIEMnl3y++hssAa6+X3ThmWrqCJhOR8nshPUnJAoava4tFJg2cZEHBtkCSfXXoKOqyoUyOqLq5o2r8InBBn8VTkt+EiZ7S3f+vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YcrktZtIMV9FTy8/hS5oHlcoNSfZwag4wZFESCMQ8d8=;
 b=mGGKQTK64t/fqFIc1PKO+PvLLaLaeZlDo7aFzAEoHgoGLUU8SOzt4YjX0I7EiUONUz7O2eLYuHPc544rXHYeXM7nranSgj/GHF/+PNitXR/2DYYHyDqqsbua6CsoagIrMzbGXRbSWsJ/IyAKPcA22TBFdOa0zfvO+e77C6lZ+41F+3flCQfq+mAKvxPtvRti994lRMMZUGkPY46vtJyNL7AYyH/AjgGYmbx7Y+HQtUXt0i7V6XgZUXVMN/E97CtsKeiamlsSneApSCmrKznWwVQWramxlk/gFhxzfdM0yzoHv8kr5gdFILxlm+It0PzvOdmrBaTMUpCUV1u+vTmcCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YcrktZtIMV9FTy8/hS5oHlcoNSfZwag4wZFESCMQ8d8=;
 b=B4caWO6+YZuw+Ytsszi6OMdNzQU4VCUW919s1xfOkYDUQ0nVu4zqvZFQIfBoEmMbp6rg8+9NVSh7OYcCiWpdFYsT+tzZc76PPW7xJbZug3z/YNbH3CS/vycGs2E8N0xGmdThqKGO5ii6ZlbkgeiSVQEqIbLT5szDyWLVcINkYRWd4i3qcbU8BoAgcsDY2Rev0mzpO20xnk6wxPCrtuB3GwyE0gCd4D/UULNPWhaRpIdaojTaL2JLj/o0NrvRGGDeb1TBOVmHDPnKSh29Fc10RdGBPhgogcyWLIhtQxWj2Q8mcXjSrsXLFzty1CYz/eotxtPPXRBdFE90DjKNwLmrig==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TYCPR01MB8294.jpnprd01.prod.outlook.com (2603:1096:400:15a::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 11:13:16 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0779.010; Thu, 31 Dec 2026
 11:13:16 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH v3] vhost_net: do not busy poll a virtqueue without a backend
Message-ID:
 <OS3PR01MB10251BE22A23870BF6C6A8092E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "=?utf-8?Q?=C3=96mer_Mete_Kaya?=" <omermetekaya0@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"=?utf-8?Q?Eugenio_P=C3=A9rez?=" <eperezma@redhat.com>, 
	<kvm@vger.kernel.org>, <virtualization@lists.linux.dev>, 
	<netdev@vger.kernel.org>
In-Reply-To: <20261231093431.296805-1-omermetekaya0@gmail.com>
References: <20261231093431.296805-1-omermetekaya0@gmail.com>
Date: Thu, 31 Dec 2026 11:13:11 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TP0P295CA0041.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:4::7)
 To OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <fa7c9e9c-2ef3-4edd-93c3-7b96ddd1dcf7@milk.local>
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
X-MS-Office365-Filtering-Correlation-Id: 36b8ee60-e06f-4e75-7380-08df672f1116
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|15080799012|12121999013|25010399006|51005399006|23021999003|13031999006|261223233016899003|8060799015|25031999004|5072599009|6090799003|22091999003|24121999003|19110799012|24021099003|55001999006|1602099012|40105399003|4302099013|3412199025|10035399007|440099028;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?Rno4Y05XZGQzZVl6NHhDWjJ3V2xoaGdhWUpFZEpSQ0ZFSXF6ZXhIblNYbVVp?=
 =?utf-8?B?VE9HSnRBOXQxVU9PbjVJUm9YV1BhQm1oeGJzdlVFdHY4T29UM1VRMnNLRlZL?=
 =?utf-8?B?bXEyZFVHR0c1Zk9TZUZkR2dhUXd2ckRyZituVXIwTXZnOTdDaGZLNFNjb05U?=
 =?utf-8?B?Q0VEUEF5WG5XSkRjMmNjcnBUZjk3cms3RjBsczh0NlY3aUJJMG1WRTNRQldI?=
 =?utf-8?B?OEQxSzl5WUJURHZIVDcrYWlxbkhIN0hhUGFjd3BrN1E2M283NjZ6eDVvL1VO?=
 =?utf-8?B?RGpDcG40MWFqWFZHcklHdzBhNGN0OXFDVjRIMXFyYi9jbm9VdXNBaU9JN21J?=
 =?utf-8?B?bUFvdlNFYzJ4ZjFBZ2UxRnF0NlRTWTNFZGtUMGR2YjRybzRpMXdpbXBHa1M0?=
 =?utf-8?B?aU14a002UGQzM05kZjJiQ1gxWkREbmt5UHV5UXVkeW9XNXBQNklGZk53MVVr?=
 =?utf-8?B?bUtabm1FeXFkcjZPc1N4MzRJRVFGSUF4MVJKWGV6Z0ZaUGxtZVJtYVFSRVlI?=
 =?utf-8?B?dzljYTFlVUt4WGlsL21QdXdjYVhCbFlYVzN3Q0M3ZDlYSFFvQTVtd2ZyYlJB?=
 =?utf-8?B?UU1yTjFvME9zSVg3RlFSaExGZ09YMXRwU2djUDRjSlkyTkxoSzA4L203VkFt?=
 =?utf-8?B?ZzNOYlNNajZvdkFxdVhLN3Q3V0RkZUpiN1IzSUkyeDA2N0RwbHh5NkJ4cGRD?=
 =?utf-8?B?VFg0NHFUeklvUjVOQnpMRnZSeTV1RUdpaUhiWUduLzlmaWMrVk5VYzNwSkxD?=
 =?utf-8?B?K2dvdmxZR3M0aVZ6NjNFRUMzVUYxTlAzUFZpSWlOK0d6YkVKaDA0T29wY0ZL?=
 =?utf-8?B?bFdxekxZNld0TnlCZkh2UlhXMGxncDVKUjJwc1Q2Wk9qeE95ZGNtYjhZM05o?=
 =?utf-8?B?R00wY1ZQOXNXR3lFR0xFcmRCNENsWCtna0JmR0UzWUFkYjZEdmxzTnVya29h?=
 =?utf-8?B?aXdFazc1RW1Bcy9XaFRLTE9XcFl6UG80dTRtU2lseDBCV0JsUUk1R1hBVXNv?=
 =?utf-8?B?SmE4ODROMVh1bjFLS2ZOUE54d00wem1lb2o1U3ZiQ2hJTHM5eUlqOEJPZEhv?=
 =?utf-8?B?NzRadDhlbUk3d1hzTTlvUTI4RnZocGZhdHJYdVV1T3NwV3YrdHR5dFF1OG9N?=
 =?utf-8?B?cUM1VjBjVlp3ZFhENWwyTUx2cXpsL21acEtxZUdvaHpzQjFqR2l6WFgvY0Vr?=
 =?utf-8?B?eUZzdTlxdTQ3Q3RocGx2ck9xMGd0UndDMWZpbXVoK2UzY0dOYmRsSVptZFBh?=
 =?utf-8?B?c1puZlJRR1JCK2l1bjdFb0lqK3Zlc090VWVqMXlGQWc4czFPVXBybURHVVdh?=
 =?utf-8?B?LzM4MCs1TXhoMFhCNys1UTZlbUlIaE1ScnA3RU9EYWp0WGlZdHNORG9wMFFW?=
 =?utf-8?B?dGgrdDFkZmdRczBDN3FDczJCZVRHS0tRWWRpbDB1bnNjRFE1T2xyd0NobGFG?=
 =?utf-8?B?Q1FTTGxoMWl4a2Urb25kK004SUhsaTYwbW03N0xqNHVRQlNwWkZQQWZoTlJj?=
 =?utf-8?B?ZlYzcXVNdUVER25OVTJlTDlpV1FWT2JoNllud2RFNHZTYjZBTmxmQzMwSUtB?=
 =?utf-8?B?eG5TNVpmMHNKaStVYXF3RG5NTHl5OHVlYVlxeVJqOWcwY21LYnhMZFNnRVVY?=
 =?utf-8?Q?pucXtL/3n4/kY29WXbG1x+239KWEp8cN92RMcJnvDoX4=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ODlGdGR1aG9oV1o5ZEU4b2U3dFJ5Sy9GTktvT3RDejRITDdPY29UQUlVcHZx?=
 =?utf-8?B?MWFXSW5jUmhESFZIOVZRSkMrQThia2xMRVhGaXJCc1dHMTcyT0FUd1EwNmEw?=
 =?utf-8?B?a0tmRVpyRnVRMHJONzlhaHhmMHYySVVqQlpHcHhpVDRXUFNOZXJoak1JSWor?=
 =?utf-8?B?dzRscVJtbllDK29WSGVTdFN1V2pFMnNpRG1Zc2hEMTM1SnlmdmtZVEh1TFd6?=
 =?utf-8?B?b1RoYy80NlJ2UUxGSlR4eVNaRlVYWFkvTHNZOUZlWURjOXc0ZXFCdTV0SWZP?=
 =?utf-8?B?U2JTRWxGYks5VmsraXE1WFpyT0RaSkh0NWJBUkhrejlVem9Ca0h3ZWdDQVQy?=
 =?utf-8?B?bVdhZVc3TThQQUNDZ1hWSU9TK29Yd3ZmQm4wejdZMTJLZ0NDOSt0NVFqakxD?=
 =?utf-8?B?Rlk4dHV1Ym1GdUd2dGpsb3g3NklEcVN6YzNXMDN2Z25uZlNxeCtiakwvNGM3?=
 =?utf-8?B?Y0NuUTFuWXg2NXhLWFRTL3VnMmFFd21kTitDYmFVYTBQdTZUVEFScWp2WERj?=
 =?utf-8?B?U2pJVVJOelhCL0dkYXJTUWxRTnhpbzZCMWdjaGdnR0ZnZnpwbnkwQUJIbGZr?=
 =?utf-8?B?RFJCSjhQZytpMG13V2NKd1JEa29QZWJUeFNtL0l1Y2dndlZWbVNkMTY0V3dl?=
 =?utf-8?B?cCsyUnlwRjdiZE9EYWVqYTFEeUJOMi9HOGF0Z3k2bmNKWnA0NVoyU21zMUo2?=
 =?utf-8?B?MlVLN3p6S1R1dUJIL3ZVL1RuZjFIZHJtT0xRUllzOWtubnZKS0RtM3RISUpI?=
 =?utf-8?B?V0NrVm5OL0JqUWtla1dCMXpjaTZtdVNlZndJZmFBRjNpWXJMZHNwbDRRMDc5?=
 =?utf-8?B?NklQb2IxUFEvV3VZS1AvTXV2OXJGKy8yTzdXSFN4SnhHdUVVYkxTS3RkRzhr?=
 =?utf-8?B?VUxHNWRjYnRBc3JEbS94SEJScXBHRnZIS2ZOVG15SFdDaHJFL1NOUGdwWFJV?=
 =?utf-8?B?aGJNcVUyenQxd2E2cFV2Rnp0QmtKNWdkWmVLZkh6N0dhY2NpVTNOdXNkNkZa?=
 =?utf-8?B?Nmw0NkUyUW5YeU1BT3FoM0tzUmc5ekFuN2I2SXZTUDRaYUtpeUlJc0pMQzY0?=
 =?utf-8?B?L3o3OEFNVlQxOXdIdkdDWFI4bFdLcUU5Q1NIVEFEalVPOXlFbkJkSWtzT1Vz?=
 =?utf-8?B?djZQK2pCRlVld0VkS1U2cU14QUQ3eGhOSE1IMis3UWd1S2ZCbVRYMUJxTE9G?=
 =?utf-8?B?S1BKZnl4NjRjcHhOMlJFNkFaNmxUMmtnOWZhMkx1dHdTMno0MDYvOW9iUU8z?=
 =?utf-8?B?N2t2RGQ4NCtMZldyTjlSTmg5UXc5K1RCVjlZcllOYS91T1VLYU1KcHNBaGV3?=
 =?utf-8?B?cjUxbXNVQm5DTkNkMnBGdzY4T0QzM0xSdXFtdDR2ZHg0MEcrTnRDRUtnOEZu?=
 =?utf-8?B?OHJiOXJkVDhKZjdXVDZ2Z1ZJZzlPMHZFM2Z1MVQ5ZjJxc3EvM1QrbkJmbUUv?=
 =?utf-8?B?dG9hV09oMFVSUnhtQ3JZdFIxL0RoSjVQMGUrK2FnSHcyQXFiUWhhQitBb25o?=
 =?utf-8?B?Ym41NFNNbFVDRjlXSnhzb0FSQW1jVngvMnhrMFBid0NadGo3d21uOEVyeHBS?=
 =?utf-8?B?NWMxM3p1Q3grb0x4WmVhQ0xCeE16MjNNb3pEN2E0VEcrV2FVbUtkQmpGbFkr?=
 =?utf-8?B?VzN1RXgyZGZlMHMraGNJdHBWQmxhYkVyMHlrVnpLY0w5QzYxSW5hdjVMaEMz?=
 =?utf-8?B?UlQzSW9lNnJ2UFg4QlF4OHQxdmlzQmNpc3pDT1lnUzNidyszRmlvUFltNFZW?=
 =?utf-8?B?NHc4dGsyUDZURkFuOHdHRGhlbmxmaVovREptc0x0UEFlYkwvODUvbzZVL0Nk?=
 =?utf-8?B?cFRKM0pEc2Zub25FYlV6bGkrR1JvR0V2TU91RlJmQ3QrczRoV2NVdUxURzlD?=
 =?utf-8?B?a0FDanYrODV1YkpTa2xiN3ZFL0s4SGN5dE5zZUFZN1ExMnlRY2REUnhNVFk2?=
 =?utf-8?Q?KN/WttKgF3TL7rEMNiQ1wZ+dkrSoL2wy?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 36b8ee60-e06f-4e75-7380-08df672f1116
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 11:13:16.0307
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB8294

> vhost_net_busy_poll() disables and enables notifications on the paired
> virtqueue without checking that its ring can be used. When polling from
> the RX path it also reads the avail ring of the TX virtqueue.
>
> The ring addresses are only validated when a backend is set, so vhost can
> access a ring that is not in use or was never validated. A backend alone
> is not enough either: VHOST_SET_FEATURES can clear the ring addresses whe=
n
> VIRTIO_F_ACCESS_PLATFORM changes, and with an IOTLB the metadata has to b=
e
> prefetched first, as handle_rx() and handle_tx() do for their own ring.
>
> Leave the paired virtqueue alone in these cases and keep polling the
> active one.
>
> Found by Sashiko. Tested in QEMU, 30 runs each:
>
> - backend on one queue only, both directions: used->flags of the idle rin=
g
>   is overwritten in all runs without this patch and in none with it
> - both backends set, ring addresses of the RX queue cleared by enabling
>   VIRTIO_F_ACCESS_PLATFORM: GIOVA 0 is overwritten in all runs without
>   this patch and in none with it
>
> Busy polling of the active queue still works in all cases.
>
> Fixes: 030881372460 ("vhost_net: basic polling support")
I replied to v2 by mistake, the Cc: stable comment applies to v3 too:
https://lore.kernel.org/all/OS3PR01MB1025169B28D8DE0157E19E476E72FA@OS3PR01=
MB10251.jpnprd01.prod.outlook.com/
> Signed-off-by: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>
> ---
> Changes in v3:
> - Also check vq_meta_prefetch() on the paired virtqueue, and do not read
>   its avail ring in either direction if it is not usable
>
>  drivers/vhost/net.c |   18 ++++++++++++++----
>  1 file changed, 14 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 2adfe3678f..cc92391525 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c
> @@ -558,6 +558,7 @@ static void vhost_net_busy_poll(struct vhost_net *net=
,
>  	unsigned long endtime;
>  	struct socket *sock;
>  	struct vhost_virtqueue *vq =3D poll_rx ? tvq : rvq;
> +	bool ring_ok;
> =20
>  	/* Try to hold the vq mutex of the paired virtqueue. We can't
>  	 * use mutex_lock() here since we could not guarantee a
> @@ -566,7 +567,12 @@ static void vhost_net_busy_poll(struct vhost_net *ne=
t,
>  	if (!mutex_trylock(&vq->mutex))
>  		return;
> =20
> -	vhost_disable_notify(&net->dev, vq);
> +	/* The paired ring may have no backend, or its addresses may have been
> +	 * invalidated. Only poll the active virtqueue then.
> +	 */
> +	ring_ok =3D vhost_vq_get_backend(vq) && vq_meta_prefetch(vq);
> +	if (ring_ok)
> +		vhost_disable_notify(&net->dev, vq);
>  	sock =3D vhost_vq_get_backend(rvq);
> =20
>  	busyloop_timeout =3D poll_rx ? rvq->busyloop_timeout:
> @@ -581,9 +587,10 @@ static void vhost_net_busy_poll(struct vhost_net *ne=
t,
>  			break;
>  		}
> =20
> -		if ((sock_has_rx_data(sock) &&
> +		if (((poll_rx || ring_ok) && sock_has_rx_data(sock) &&
>  		     !vhost_vq_avail_empty(&net->dev, rvq)) ||
> -		    !vhost_vq_avail_empty(&net->dev, tvq))
> +		    ((!poll_rx || ring_ok) &&
> +		     !vhost_vq_avail_empty(&net->dev, tvq)))
>  			break;
> =20
>  		cpu_relax();
> @@ -591,11 +598,14 @@ static void vhost_net_busy_poll(struct vhost_net *n=
et,
> =20
>  	migrate_enable();
> =20
> +	if (!ring_ok)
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
