Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796399664;
	b=b1puuMbtR/i0lUSgk4GXJ072YuW+Y5jvzdjjsdq43oEMPZojHxEd312/pTkL+IgA/aEE
	 XSGWo0fZZ2QTem/kVavhpIFEgraDzLqSaICQo86Q4b/EgVNCWQEW0TmwTCQcqwkra7syd
	 sjeJlZPnQbQmklI+IWizaBBHrxdQPylYqlJj3Dfd/MP/L0NSc/1KO643LojmAtIG/oPOG
	 Dy2VWUUKKRp7TEgy+sGaeCIJH3F60ihGUBgbsUzTo23p8R/7AckRVXY+qh1bnP18V6G8s
	 u0nlS8zWtQv9sb033TLPAQl8kTus1eBH1JVwXuouSdlMjdQa+7SHd2+8b8t2+slscUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399664;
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
	bh=ZmW1jUVL9KAcuCzZBmB3QtAbFzCFBBymeSCOdfSi5wc=;
	b=QGIJJwaKsno/308KHlTIZbKXvMsWmYCPPLShpqzysFHa4Y3BAxG3Qfds3fDGCBC813dd
	 Pe8Xa+MViLCdDnBvYiFwxK/yJSdA2clKdrs4kGMLioqtZZRKoeLitKMFX0duNLHPWOOhD
	 HAIYYaX9GDsdm+/wxOheuFZkFAuhsWq106Hot4ONW0wOCNOc6t60YgyxdwP1bJ9FDj9Je
	 ZKmcK8mbIHy1VIDHumtgkD393UpfRVsrWxgeY1n3IE2Cn9rZ4Z8wwCnuFbZTXFaHVqhE6
	 HEOCJs1gNlJF5vx/cEwdRHEsghbIjXvqhkIibm8JNT1nl+ahmpgvR6qw4nwYiIS7V9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b="C/La9LV+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.1
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010001.outbound.protection.outlook.com [52.103.66.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CA9606A338
	for <virtualization@lists.linux.dev>; Fri,  4 Dec 2026 15:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95CA9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=C/La9LV+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aGMh6bajjOMN8+OdIHmqZVWHf2JAadhGaNT0CAnlaCVMCPjOviJ0OZs0ntl7IDuU6IS7yYoTgoUhDjs2UxxhMCeiLbb6OZh21JiEvp7oDSqEBeDYLKDl/evjuuADv8m69mMn2YhHxlR3H5wi+99BuNMlAnO5FdoaiFxXgqblWFdck5uBo1Gxg4qoXN7zeR/rEVe5beMZzT/o0m5eUYq0FJxNbhfPrgrkvXSbVw8l953NkHS2DnsVldXwlfg+ZBwxb+wPMQbggUkOe37Z+636OXzI6h18MYLKjiTj0iOdwbmpsFgb5/8oRyD6G0u8+dFoVdlhY6qk//zIf8anT+gKsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZmW1jUVL9KAcuCzZBmB3QtAbFzCFBBymeSCOdfSi5wc=;
 b=Moje7k9hQ3NFxf2vSZQbz00kHfEir/zrnw+6q2JsdaA68CGqax9wIE2oGulw/kIa0iG4/1cUNRRctaHv2DJN5mO09bsDqw0tbjX2J16MI2u8qAQ8wtekzHk/YT1sT4ZlO8YSPqvDnuykgghptC/MYS29Wy8pPeZLvkpZBew64er1eeyhHebCPO5bf5jesE4cZC/o/5RYprOQfD/C7R7YLWmZVMpOu3Xyt8YLyg8YbzBchy0yI7wm8Jco11p4hOB/XmBuqaEHG8W9ebEbf6zqdsVUbireeCY/BLC3ikWm/QSXCqTUnLBzGKYd9nUtuxc/vbiKTi2asckLT6Iabon3tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZmW1jUVL9KAcuCzZBmB3QtAbFzCFBBymeSCOdfSi5wc=;
 b=C/La9LV+5ejk2r62bEOrIhhnmmyvyri5eakVeoC6ZvcrSKS+1dLfBuVYuAkwqDHoX3LgNwN4P37/KfNqBc8NMqNoJDULwEEqZuuF0r7iwO3g1gO0m6nVkkFOdyseG+TqdxjhbF2h9yWt1PEgbf/rGIldTcZ6kTJ1Ji1wk/BvtJo4f6+t7qQr5zMoMMQA5LnLRuTA6rWERXfTBilHAx1NBVi2MRYRYa7gCVJy04ye8YpL+IioIJWlzlpPAQa67HK00ntB1wRew1AS5F1Ifb4ftZFElWXJgKr1h5h3KRdLBc0SMXJZ5A5sbJPYtboZrZcOaMaRzNYSYLi6jDkXIBBnNQ==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TY3PR01MB10093.jpnprd01.prod.outlook.com (2603:1096:400:1dd::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 15:54:19 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 15:54:18 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH_v2]_vhost=5Ftask:_avoid_hanging_in_vhos?=
	=?us-ascii?Q?t=5Ftask=5Fstop()_when_worker_is_frozen?=
Message-ID:
 <OS3PR01MB10251E244CB22801F00AA0942E74A2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Prabhakar Reddy K" <k.prabhakarr84@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	"Jason Wang" <jasowang@gmail.com>, "=?utf-8?Q?Eugenio_P=C3=A9rez?="
	<eperezma@redhat.com>, 
	<virtualization@lists.linux.dev>, <kvm@vger.kernel.org>
In-Reply-To: <20261203162142.787153-1-K.Prabhakarr84@gmail.com>
References: <20261203162142.787153-1-K.Prabhakarr84@gmail.com>
Date: Fri, 4 Dec 2026 15:54:14 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TP0P295CA0029.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:5::9)
 To OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <8369b9eb-a791-47cd-a6f2-bc22fd5afb69@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TY3PR01MB10093:EE_
X-MS-Office365-Filtering-Correlation-Id: 107ae591-6c20-4813-9680-08df521edac4
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|15080799012|8022599003|24121999003|22091999003|25031999004|55001999006|24021099003|19110799012|8060799015|25010399006|6090799003|5072599009|12091999003|3071699003|3412199025|440099028;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?TGRBcVlBVFBpTmxQN0RpVSsvR2dSb0FNb20vSlNwT1krZE1pTU15M2x5WVkx?=
 =?utf-8?B?eTYyVmZsTHQ2R3ZTZzNmSG91UXZwK1p5QjJWbUptOUF6SW41aXVzNEFiQTRS?=
 =?utf-8?B?QThnc29VRGRQUnJGdUhBVWkvZ25qeWR4R1N0OXQ2U0Y0T25vUmJEYVQ0K3pR?=
 =?utf-8?B?RFJ6SFJmNUVyUk9CNTNaWmFZT3lTNytVelh0S09LSzg0UXNPS2g5SXN4N3Rr?=
 =?utf-8?B?YkFnNU9pcUVIR2E1d01pS3FuaXRYY3QyUnFwRFl3RXpacXZZbUo2TTZ1UVlT?=
 =?utf-8?B?dmxkSk9BSjJRSTVxMGEzY3RwTEN3dzlTS3U2VlErTUVzKzdSb1RQWEY3LzR5?=
 =?utf-8?B?T21UMnRWT0N3V0QrMS9DTnJRREJVSkZ3cGNiNFNnQnAwVVY0N0Q0UjRNUnZG?=
 =?utf-8?B?aHFYbW9SNkZucHh5WlRyMk1Wb1hkVlBvOHB0ZnhkM200MFdSTWs4UExhbFFj?=
 =?utf-8?B?b0JKdXFiQ0JKc0t5bGZPdlRxRXJ4OHhHNEJxYWJUWUN6OXcxQUlycjcxZ0Fx?=
 =?utf-8?B?RVdhR2t3bFZGbzVZZ0Z5T0pCM3pUTWVQYVgzMWxPWWxtUUNHWU04MmhlVEp3?=
 =?utf-8?B?TTU3SS9iVFkwTjRYczVaZEE5YVpyTVhrNGtVdU9vOFRva3BtQnM1T2RpbTlw?=
 =?utf-8?B?OTFkaVhYYmp2L1VrekgzRGNJR240dXFYNmo3WGFMQnhaKytwaklqM3licHBw?=
 =?utf-8?B?Nk5razY3TGZheWdrS2lyMTdWMGJ1L3ZmNFFRWnA0czZ4VWI5T0FiNHRBTENO?=
 =?utf-8?B?aDloTjR4SDBxeDg2dU9nQjN5SlBZeERjWUlJNFJleGxuaFVUY0FTbmdPa0RS?=
 =?utf-8?B?ZFdnUzQyUVpWdHpxSnZsMm4veGRoSWoxWFd0WENrVk5zZFRXZmlwb1F2Mjd0?=
 =?utf-8?B?WStSTXNIdzVIT0VtdXlnd3RvZTc1NFVNaE9KZ01mQTJMLzJPOHhIMENQTmJ1?=
 =?utf-8?B?MkFIZENKa1JXSEw4K2taS29VN0l1SlBwVDljVnFUU0lFSzljSlNXVTB1WnZk?=
 =?utf-8?B?U3o3Qmw3bjh3QlkxeVI1dWVDeWdvUDBSaXRiT1UzMmpMa1lkcW93Y2ppM3hY?=
 =?utf-8?B?SmZ1M0hTNWZPc2EvaHErcWtIdEN2UWVXNHFOalNzYW5zc1R1RC9IUEl0cmxR?=
 =?utf-8?B?Zk5iWTQrTzA3amFXM3ZMVC94WlBKaGNWQ1lLMVZYdUgzSnZzbGh0THhRNWl3?=
 =?utf-8?B?QzhUdTBxY2JNRHJpeTg1MGF5WDMvUkkzM2hubGVvT1UwdXE4YzF2MlpuMmlm?=
 =?utf-8?B?YzhHNmZRdzJ5dG9lNjZsQTFKYXQ1N1JWM3YvSmNsN280WlpkRGozMDdoSVRk?=
 =?utf-8?B?azlvc05kT0dnbEw5bE92SkszWVphN2hsL2dhOTJ5SEcyalkzMURGR0I2NzJ2?=
 =?utf-8?B?ZWFYQitPRW9lRGh6Q3ZrR1hpT2pYL2NxamVPL0VZdVRmZDAwcERZVlJ6M3Ns?=
 =?utf-8?B?bXNoUjZpWEZpRzExc1dKZUxvYVlKWDlQVHFEayt4VFR5Mk1PYWVCazM3b1RI?=
 =?utf-8?Q?FQZ7/3sfFcZNtnElBCnvmJAlRv4?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eUt0VHJ1Nm5kbFM0M2FkK2lPNVBRVXpGV2srNUJSVVlCTVFOa3BnMEtJd3JV?=
 =?utf-8?B?ZVU1Y1hzZDc3RkFQUzR4S3BwNzB0VTRabmxTSnhkSHhWUERhaVc4bzFHVUlG?=
 =?utf-8?B?MjRpYlRjSXV6blo0aFFwZFBaaEU0YzAybXZVTVZhbEZJclRlUGJ1dERsRVZ0?=
 =?utf-8?B?UVBGL2RYMlloaG02YzRxdERjeDNWbFRiZGltekRiS1NTc2ZpejZFRjZlbmJC?=
 =?utf-8?B?UWMwZWpZUkY1c0J1cmVSdk5nUGJUdTFtNmNSMFFHaFZpTDZ0OW1jOVRsM0dF?=
 =?utf-8?B?TnZ3RmRoVTg3RU4veUIxdzZHVnAwditnSkRUeXhhcVBBNmFzUUQ0NjNhQUF6?=
 =?utf-8?B?L0paek9tWU82aTg4ZGRrMkRjeDNDeGhpOUxDRU1TMWtpZUtGbEVLd1d1TjNs?=
 =?utf-8?B?bU5qeWt0a2xFQWdFV2JUbzlBWjkzNDdqSGxsYm5TZ0NyL3VYZjlOVlJ5WCtB?=
 =?utf-8?B?MDJtMFlncFR0bFI3T2dSTk9XbmREcnk5NFB2dlBzSFNkeFM3eUs2bkx3MnNv?=
 =?utf-8?B?Ym5rRnN6VkNYOU9qSUgzUlJHa0RKU0dKamQ3WUU1dWRlUVhkM2RWU3YycnMz?=
 =?utf-8?B?MGU5RFFFZWxvWUlHTlRuUWFCa3NXbmNMbDlkR1RrV1hramN2bGdzUmoza0pE?=
 =?utf-8?B?VTBJeVMwd3VSUUNZYVhXUnM4dm51K1E3SzRWVEV5UE4zRGpZWERVV2pVMXBF?=
 =?utf-8?B?RTNLQ1Jxb0ZURGFHc3RTTkh4NUNtbHN3RlhoUTZjUCs3Zm9NYy9WQVNySkJo?=
 =?utf-8?B?bEVDN3VVZXhnQ3dLTDE5YSt4V3IwU3ZLUDZVZHVmVFc4WGE3VFYwK1MrZmc3?=
 =?utf-8?B?a3VPWVVHcjJaZkRrUXVueXh3cGw2T0VGa0xkTm1JTnkzVDZPRkRzbjdXMURp?=
 =?utf-8?B?alU0VzVPQnJ1dnRZN2FzdHdiZnVidHlyYjZXSUdENkJnMjl5RWNubThIRnB0?=
 =?utf-8?B?c0NXR2VWRFc0M1dVRnNHV053QWIyaWx1NXNWRk01cVlqMEFXbjJIMlF2cFJt?=
 =?utf-8?B?Q3lOMEFxSlp3dytqMXdxdkVWd2w0akZJR3hwTDdZUnB5MzkrV3NaU3B1RUpi?=
 =?utf-8?B?cW5ISmlQVGN1dmczTWlOb0RlSXpGdG9id05yUWJrZjdycUZNZDZJNndvYXVr?=
 =?utf-8?B?MEFoQ0VEUmhqWXNWMHg1bGM2SWViVFZWeUd3S1YrZjVKUnEyUzBWb0puNmVm?=
 =?utf-8?B?TkwyVHA1eFBlWFVxaTFMVytvcEVYZFdaaTBHdnlQMWtEVkt6Qmd3N1VmeHl4?=
 =?utf-8?B?c3pOMldqcE9VY3FFazYxemljVzd5WnU1Mmd1WGNMZmNFU3lIQldONjVOOTFS?=
 =?utf-8?B?bFdKeEQ0VSt6N2NVWEhGY2FNbWUrQ0FFNkM3ay9XNGo0a3haUDdqZ1F0ZFkr?=
 =?utf-8?B?RXRMa3BBUytCM2V6bzAwZWl1N3NhTG1lZkxRT1d6Y1hZK2JyYnc0S00yejdV?=
 =?utf-8?B?Nk9EVlFEYXM0U3hSNXlVT1BHYmoreklhUllESGZuSzY2RElXSC90VDZSZmpV?=
 =?utf-8?B?Mklmbmp2dmR0ZEpHMHZCdFVoUG9JRFdzR01EdUpxdU40U2U4ZnBJWVp1ZmJ4?=
 =?utf-8?B?TFlzdThVdVJ5MVhNSHV2RVpHNkVTdnhBNjB4RHpHRm5TYUZRTkVybEg2SVJW?=
 =?utf-8?B?U28yOS9MeFQvWDJjMHpMTHNJMUVYbVBHeGlxTFJBeGFTT3lCbXA1S09IdU10?=
 =?utf-8?B?aENjSk5xWnZaM3R3b1RWOTJhenZydFFuQmVIWDd6WWd5T0xGWTF2M0dWNTll?=
 =?utf-8?B?bys5WnNPL3R3NUR1UDBubjAwQTZsSmtobjBpeW9PNXBXeFVyTzUwbXFNaUpS?=
 =?utf-8?B?UFY3ZEtGekpIaTZHYmpjNEJidW9EdGt3TGR6Rkp6djhZZmZIYWlSWVN0MDhq?=
 =?utf-8?Q?qfJapdxSn7ALA?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 107ae591-6c20-4813-9680-08df521edac4
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 15:54:18.8823
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY3PR01MB10093

On Thu, Dec 03, 2026 at 09:51:42PM +0530, Prabhakar Reddy K wrote:
[...]
> +			dead = get_signal(&ksig);
> +
> +			mutex_lock(&vtsk->exit_mutex);
> +			if (test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags)) {
> +				mutex_unlock(&vtsk->exit_mutex);
> +				put_task_struct(vtsk->task);
> +				kfree(vtsk);
> +				do_exit(0);
> +			}

Hmm... this looks like the classic mutex_unlock() UAF trap.

Acquiring a mutex doesn't mean the previous owner is done with
mutex_unlock(). It may still be touching the mutex itself, as
documented in mutex_unlock()'s kernel-doc.

I think we can get there like this:

  vhost_task_stop()                     vhost_task_fn()
  -----------------                     ---------------
                                        get_signal() returns (thaw)
  mutex_lock(exit_mutex)
  set STOP, sees IN_SIGNAL
  <preempted>
                                        mutex_lock(exit_mutex)
                                          owner not running: queued, sleeps
  vhost_task_wake()                       (woken, not yet running)
  mutex_unlock(exit_mutex)
    __mutex_unlock_slowpath()
      release owner (WAITERS set)
      <interrupt>
                                          runs, takes the lock
                                        sees STOP
                                        mutex_unlock(exit_mutex)
                                        kfree(vtsk)
      raw_spin_lock(&lock->wait_lock)   <-- UAF

Managed to hit this under QEMU + KASAN on vhost-scsi
(VHOST_NEW_WORKER, SIGSTOP, then SIGCONT + VHOST_FREE_WORKER
from a CLONE_VM child), with a few msleep()/mdelay()s to
force the above ordering.

  BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x76/0xe0
   __mutex_unlock_slowpath.isra.0+0x110/0x580
   mutex_unlock+0xc2/0xd0
   vhost_task_stop+0x157/0x1e0
   vhost_worker_destroy+0xac/0x100
   ...
  Freed by task 110:
   kfree+0x17c/0x460
   vhost_task_fn+0x504/0x600

