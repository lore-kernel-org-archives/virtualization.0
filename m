Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797504923;
	b=teaP9/eLDLZg0vMnUy2JXWCGoaY2GGDWbI7c/GSEKPN5WmRarSkGX7X7tvoFkfVMrJuG
	 kVDuobI1PEOZsUc2pOQtfrLghXoHB3OFcAt+RyaV5vNQNwZotQMuVbjWO8N/kp/lpTtiC
	 gbMxtxHKHXhU7SbzfZZcPZVRmCa6iw9zRJvhkI0pv45fldCZVZ/jzIOXoVncMNfwxrHap
	 kza5lMcK2OtGUgknUeDcB446j3SMPMVeoCFqihmCn70pQ4y5WAvUxBx4GxAr6XDN0V90K
	 kFB3UK9kBZKF27m4YSiyz0tX6lEh65fbKEiEnAwvrFW6ePUXmIINKmi6ny7SwkHMxHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504923;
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
	bh=6ikxDEffXqioAL7AKGmlJqAGam/95UFxvcG43+8Jud0=;
	b=yQT14j38UctBLhbv+Tciy0wNBb/AZXCIuMb3EpI9OX3zjD/UKT20Nlj0ZabK86xo9lGF
	 bxbFcYTzN+gunx2Uy5sIfLuXsNgQ8gldXC62JHu+GoJ4xBCnbCzU2va6TK+8XdcPeYEzp
	 dQbri/zxWeby9ufkm6fRm93syWYLtLWR4QxQEvYqcRq6CwPtpbIIbjqEyKzneYX3bRhdO
	 kJXdks3IQsLqAKk0dM3HbtL+fQtPqbUfuutLHw/370H03jf0PQ2mFBoNVTIOhzo5XPceo
	 NsOKhVDr0Jli7HV49dVJ8vmK747/d80fapOkcSybl2z+7s5tmi5eH0XxUrhm8SYtRZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ta4xe8Zv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.30
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011030.outbound.protection.outlook.com [52.103.66.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2E5606A334
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 10:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A2E5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ta4xe8Zv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QD2jjqhtHQX8cMVn6tfahEbSIqd2fn+LbUbKoxJ0QBZgfmk/g7tTjO/7n+n8Q6QVvqSav7DvM6TfRS5L/CYp5813CxgLOtxrHeAfq+TpoEVX07c0PwWXiQn4eijHMhLXKel4uyPuI4bkWyLHY6s61yyy+Z37TIFyJtZcFyEV4G3yLpCV8lDFp2zDBVVctn+rC22CgzZ2Fl75HNB5yaeBkBwmuG9E0A4M2/dQdY1vbLN3b3Mf+gJWIuAZDt3VosHFCFUJr2DA5NYbFjTh0OTruaQpJqFlrxrQ/Sj/UvXO/q5lnXMedQD9ZrY0nkSyHwdgOu+lEmYIWNN29F5sXukfJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6ikxDEffXqioAL7AKGmlJqAGam/95UFxvcG43+8Jud0=;
 b=IxO7vXZkKdcemqlg0IX04VSHQTO/LSS2GoLDFm8+e6sZlInYRgDV//WJZg2/IJhzTlGQIXMrO5q/TE19W0JQBuSug5l90GVGMrLJePI9+i9TI0ub7h5kVK1Wb3q6Ry4Cxac0CF8+vp80Q26tHRNvX4ViOFbZg2GkHu110y2cBPdRKQ5cS+dwm9vw+woGIH3QE3Iu9rZYHCVYNyaIma3aqPIsURZ0qFNxwi5S+R1+a4/ZnZLoXB5eY9F8GITrRukzclCAUIdqNQqvwAxhGHOLI48Q57YHZQbshCvkG8PrIF9VJi+LhZndIaDx9Tf+fpPdzk9Ebb2bhs7VIXtT8PwxdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6ikxDEffXqioAL7AKGmlJqAGam/95UFxvcG43+8Jud0=;
 b=ta4xe8Zv5eg+n7gKp0FmsO3uLsBORjsTESs9HRVwLrBGbcHv5Pawi3axVqnN5NjCnldm4D5KEoRWEE/hlw+Kyyj6U3DZlMpKhgpHeR1ZOnH0Sl4Sr/deP9uhm8BZFFBBpJCZvlPVdkcSQSKilEwprg3vmYWOZ+NYFFy0HHIsTCQmPB5XFADbrzu7g98QT3otc1t8JONwgA0k8fR6UyPCZZt6v77F+r+26jCYYMa+Yi3p+bz4dsBF8ZSftxnf2yc+d6YUx6cPvpOyaYJFphwT9/TAlCVYz5pYwpVhjzvW5ggsWT127T3S/MOHDiMQafH0CoAxGKoGjJeGEc5e+zJvjA==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OS3PR01MB10280.jpnprd01.prod.outlook.com (2603:1096:604:1e1::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 10:55:15 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:55:15 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH_net_v2]_vhost=5Fnet:_make_the_XDP_batch?=
	=?us-ascii?Q?_path_drop_bad_TX_packets_like_sendmsg()?=
Message-ID:
 <OS3PR01MB10251111A97DD5EE5707BD336E75D2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <mst@redhat.com>
Cc: <yanhaishuang@cmss.chinamobile.com>, <jasowangio@gmail.com>, 
	<eperezma@redhat.com>, <davem@davemloft.net>, 
	<edumazet@kernel.org>, <kuba@kernel.org>, 
	<pabeni@redhat.com>, <horms@kernel.org>, 
	<willemb@google.com>, <wangyunjian@huawei.com>, 
	<zhaogongyi@bytedance.com>, <kvm@vger.kernel.org>, 
	<virtualization@lists.linux.dev>, <netdev@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
In-Reply-To: <20261217040410-mutt-send-email-mst@kernel.org>
References: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
	<20261217040410-mutt-send-email-mst@kernel.org>
Date: Thu, 17 Dec 2026 10:55:10 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TPYP295CA0045.TWNP295.PROD.OUTLOOK.COM (2603:1096:7d0:7::6)
 To OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <69d1d2c7-77e4-4d16-95f9-c3846fcc5c8a@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OS3PR01MB10280:EE_
X-MS-Office365-Filtering-Correlation-Id: 46552920-4df0-4a56-eb56-08df5c2c3b7a
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|55001999006|15080799012|25010399006|51005399006|4140399003|5072599009|8060799015|6090799003|23021999003|22091999003|24121999003|25031999004|19110799012|1602099012|40105399003|10035399007|440099028|4302099013|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?Q1lkcGRPeno2d1VxUVNZRzlYbUVnNlYwdHF0cEVxcTRjaVlTT1FRRFVBcER0?=
 =?utf-8?B?VlF0RlVJRCtpYThnWE5YS3RsNFYxOTVPL2xHaUV5bkRzbHl5M3UvbXk0MC9O?=
 =?utf-8?B?aG1EcnM2aVBRY01obGMxMCttdUh4dkdXMFJRZDJxS2kwZVRqMXN5UnFJQmZI?=
 =?utf-8?B?M1JaMVFvN3ZialJzdC8rdDFLRFFtWi9Jam1LNnZ4T0lFRnErczZjaTdla3dn?=
 =?utf-8?B?Qm1HVDJaQzQxT2xYMmxJNGQ1Vnc4UWtHeHkxOHF4T21SVjBrSFlxS3k0dTJP?=
 =?utf-8?B?alpQMUQ4aGVibm5PUG1TRUNtQ0NIRFY3QjJuaWxETmR6akt5UkZRditqdHh3?=
 =?utf-8?B?M2lhcTlSZExUV09IS0hIMXRONWZpS3IydTBQQitGc2E5UzZRV1QwZVowc0ZW?=
 =?utf-8?B?dGVNZXA3bjVKYUdYQ1FVcXZQUUg1MWV5SHUzN2Y0VjAyRXZEWEcraUR1cXBH?=
 =?utf-8?B?amZVUXAzVnUvaDJBZ1BsUzhNQTNHUEFpTG4xMEdZOXNZN2htcW1PL3RUOEVx?=
 =?utf-8?B?RHhTMjBqUUxxeDN3MXJHQ0w0VWliNXVjZlo3RmY1NzZBUm5mS29Ha1pRZUJ6?=
 =?utf-8?B?OS9vSEh1RmJrbHltZUlFVExDdEU2c0UwcVB3aHpqZ05qV3pxZjAwd3c1elVS?=
 =?utf-8?B?VmlkRGQyMlZ4clhZL3dzSUpzRDlXWXRybG1oTUE1UUJRS2V0ZGdWSURJQS9x?=
 =?utf-8?B?UkE1UC96MTVlb0svTHlWMWJGNG1GU0ZLNmRvMFpNNDE4Y1hBZmd1T1l5WW1G?=
 =?utf-8?B?K3o4RENtRmppaHcrTTVNZmcvWkYzcFF0OUpEa3JXZndrVnF2OVR1WEUxNm93?=
 =?utf-8?B?d3ZiNlJSd1o4SUhkZUJTM01iSmc5N1p0Z1VoYmhqR0I3b1l1K240NUZzUTV0?=
 =?utf-8?B?MFlyL0xJNE0xTU1MR2V4RlBzamN0RHozS1pPeGNHMzV6cVhQbnBLYmJyMjVk?=
 =?utf-8?B?TFdVYWdtaW9yRXRkaE9yUC9iS2pPMS82QkFtSE5mYlVaQUVzTTBrM1krem5j?=
 =?utf-8?B?eHJUc1RhZlg5bTZtdUFlNkV4U0Mrc2Ixb0JLb1F0WlhqZkUwOSsvb0Y0VGVJ?=
 =?utf-8?B?SjFpSVRHSHV0bkVXbUsyMWxmME1GcXlpYUdUU0NIR3pHVVN1aW0zeWdFOUpO?=
 =?utf-8?B?UUlqYXZzR0M0MUtKZGxGay9JMEk4b2tNMlFoYm04NjNPQUFRUE85TEd4bmZI?=
 =?utf-8?B?REtZejcwUHplQW1WZDNqYUVhbW9vRjdnZEdXb3phQSt6elRQck4rK0FISFdm?=
 =?utf-8?B?cU9NYXJ0TGVkc2I5ck9RTmdBTXhHWnVYVVc0NUx4cjdxY3ZnZW1hckVhVHNM?=
 =?utf-8?B?OHBWaUFocHRhZU14K25nVU1ETTJkTy9tZk55cjNtYTJvL1ZmMHJ2Mk9BblNG?=
 =?utf-8?B?dFVZRUxrMU43SWlWQUp4cVBRWlIzSzJNQ1JBQlZPZUtydHBGR2tKTXkyWnpQ?=
 =?utf-8?B?c3FPOWtOZmtOdWJlSGJxKzFPK0tQMjNOSTIrV2Rjanh6MnZ2NDhYRHhSUFNp?=
 =?utf-8?Q?KguRWiIvCCXB6nkv7SekiFuGcxq?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?LzJhS0ErRk52dTBkNU9MWVhvQUxXNkhYT1Z6MXp1Z29XSkFiSzh5dVdEemlr?=
 =?utf-8?B?QzRibUgwTWFYT0xDeC83aktNa2dpWXNGcnl6T0d2UEwxNElKc0xjZEowNEZq?=
 =?utf-8?B?cnd2UFRHUU1TNW1JNEcxKzE4NEkvVEIyKzlaUFZMM3hvdng3eUQzams5Y2Uv?=
 =?utf-8?B?SXJaREU2cENwaTR6T2ZBeUtaT0x2TFY0a0F6WFhaSlEvQ1JyRitVWG8zSlQ3?=
 =?utf-8?B?QU9YUjg1UXAyNG80L2FsWFowRnAza2lSUDhNYXdUK2wrRWp4STBmK2lFdzd6?=
 =?utf-8?B?VjVKVzV3MXpFV01hZE5MWkZLamF2V0hTUC90NTlrOHRjKzliSHFwY2t4aDBi?=
 =?utf-8?B?L2FFanZkd2tGSDJjUmluL2JCZmtPQkpnN01FNXo2VFlYKzREWGVkaW42VGpt?=
 =?utf-8?B?MzNwTDZ3WktSN0RmN2cvMUVOcy9UQWM0ZmpGODFzb2pseU56MGg4RlE5Vjc2?=
 =?utf-8?B?QWdNQ2NJMmx6eGE4dExCWGlGekt3MlU2aTFoeEVubDRCWHBMZE9LMEMwUnhJ?=
 =?utf-8?B?K1BZbHFxd0dBdktQelJwSnBySVhzWlgyWG9HSHNsZkNNdHBFcktjKzZHRzVr?=
 =?utf-8?B?a1Q5Um0yZlhJZldCTExpeUt3d2VOUnpSK0Zwa29WdGRyWFNOSFFNb3pUM0E0?=
 =?utf-8?B?YlN6OS9VZW9vNTlqd1g3dkcwajBxNjBSdEdNKzJMNS9qVGljSmUzT3JOU2s1?=
 =?utf-8?B?OHRhQjFxcmtBS3hZWThsc2htQWc4aEw0WnNBOHN0Y0dnQ2JYdkJab3JCYXdk?=
 =?utf-8?B?cEozZlNUOXdoeER4ZXcvMnAwSCswL1JjeStpbXNsTjQ1NzdpdktYWFZUMnZl?=
 =?utf-8?B?bzNidTBUcFR5WW5kbEdOQnpCVXZ0dHVkZTh3UHpNWTJhb1lHZnNPUHFYOU91?=
 =?utf-8?B?TlJBd0x4enUrOFpTeU94dXZ6SXNpOG9xTnpGdUpHZUR3SHRESHhxblJIZDF5?=
 =?utf-8?B?K2U5Lzh3ZjBCbWdHSElhNFhrWkhKN2ZtMFZtZGxSYWFZbVdNVUhvcndPSUZ5?=
 =?utf-8?B?WGVocVZnclJ3VWNoU2tFNzdXRll3SzJJRzI1S3VxTE1mYSsxS0FKbE1CVXhG?=
 =?utf-8?B?VXE1MlpvYzhMeG90K2RtVy8vbS9acWdWWmUxNStMMkxSODJMdmRjSThLV0pX?=
 =?utf-8?B?SFdIVVlwN2lLZkFTUElVK2h2NWFVa0gvUlBHaDM5V2hubmVLWThteHRrRlAy?=
 =?utf-8?B?WTV0ZysvVXRNZmwrN2UvOFFSemZzMTdGZ3ZGWEc2QTVaNklKTUh1dkRML1hN?=
 =?utf-8?B?SGpKUkxmSHhxMUFNVitrWWFSUlpaMmpHL2xKaTRxb1YvNXBMTjUzTHpVSE93?=
 =?utf-8?B?OHZBSEZKdGN5VlVXcjZtb2x2R3QzSUkxSnk3cmptMnptazlZeGJVZU1YeXFu?=
 =?utf-8?B?YmRpRlJaQ1NNQTROSXFYUkVmOW5PWVZ0N21xcVFnWDNIVGdlOUhVcmdIUTh2?=
 =?utf-8?B?SlN6K3B1YndBSEs0M0dxSWdyemljeXF5UnUrbUlOdWpKNnhqOUV2RGZOaXdX?=
 =?utf-8?B?ZURxTCtTdGM5WnVVRExwWU1JZjZQMVNlNG8rMksxNDFRa21WdVNiRGk4VGhY?=
 =?utf-8?B?bm4vU010SDRpYjFEamV6RUFTa2dUSDlvdW53ZXVzYjlKd2dsUnVpTkJya2Vi?=
 =?utf-8?B?ZllhUGx3NUc3eHA1OCs2YU9odWFSbzBNcjVJSEduVjE4S0t3dkgzUm5sVjZC?=
 =?utf-8?B?K3o1SkwxcFdnU1FpYTBMV3ZSK2pKakordXVzUnBBRUo3eG10RVpkKzB4T21D?=
 =?utf-8?B?SHprbFBHL2hCaHJOYjlWdFRERnNkcnZTb25QaTJuYXpndnFwbHhBVjBveGNw?=
 =?utf-8?B?cEdQUEZsbmdUK2NYLzBZbUQwdWhFaWdiejRTbmduYk1VWENXUW1ZZmxCaHM2?=
 =?utf-8?Q?5YqwfIdkKcGER?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 46552920-4df0-4a56-eb56-08df5c2c3b7a
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:55:15.8581
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB10280

> On Tue, Dec 08, 2026 at 11:58:38PM -0800, Haishuang Yan wrote:
> > With unlimited sndbuf, handle_tx_copy() batches packets as XDP buffers.
> > A packet that vhost_net_build_xdp() rejects with -EINVAL or -EFAULT,
> > e.g. one with a bad virtio-net header, is then retried forever and the
> > TX queue stalls, while on the sendmsg() path tun rejects the same packe=
t
> > and vhost drops it.
> >
> > Drop it in the batch path too. -ENOMEM still falls back to the single
> > packet path.
> >
> > Found by code review. Tested with a bad packet followed by a good one o=
n
> > /dev/vhost-net: the queue stalled before, both packets complete after.
> >
> > Fixes: 0a0be13b8fe2 ("vhost_net: batch submitting XDP buffers to underl=
ayer sockets")
>
>
> More like dc9c9e72ff3b?
>
> > Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>
> > Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> > ---
> > v2:
> > - Drop patch 1, the oversized frame is now rejected in tun [1].
> > - Reword (Michael, Jiaming), add the missing \n (Jiaming), remove the
> >   vhost_tx_batch() call before the drop (Sashiko).
> >
> > v1: https://lore.kernel.org/netdev/20261206132636.17250-1-yanhaishuang@=
cmss.chinamobile.com/
> > [1] https://lore.kernel.org/netdev/20261208064041.21819-2-zhaogongyi@by=
tedance.com/
> >
> > The issue was found with the help of an AI coding assistant.
> >
> >  drivers/vhost/net.c | 9 ++++-----
> >  1 file changed, 4 insertions(+), 5 deletions(-)
> >
> > diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> > index 4b325e771645..438a0ef11a75 100644
> > --- a/drivers/vhost/net.c
> > +++ b/drivers/vhost/net.c
> > @@ -824,11 +824,10 @@ static void handle_tx_copy(struct vhost_net *net,=
 struct socket *sock)
> >  			err =3D vhost_net_build_xdp(nvq, &msg.msg_iter);
> >  			if (!err) {
> >  				goto done;
> > -			} else if (unlikely(err !=3D -ENOSPC)) {
> > -				vhost_tx_batch(net, nvq, sock, &msg);
> > -				vhost_discard_vq_desc(vq, 1, ndesc);
> > -				vhost_net_enable_vq(net, vq);
> > -				break;
> > +			} else if (unlikely(err !=3D -ENOSPC && err !=3D -ENOMEM)) {
> > +				/* Bad packet: drop it, as sendmsg() would. */
> > +				pr_debug("Fail to build XDP buff: err %d\n", err);
> > +				goto done;
> >  			}
> >
> >  			if (nvq->batched_xdp) {
>
> The only issue is that we have an existing buglet:
> sendmsg failures are retried but they increment the
> dropped counter in tun.
>
> With this, it will happen more on -ENOMEM.
>
What I confused, is that if_link.h comments `rx_dropped` as "received but n=
ot processed, e.g. due to lack of resources".  -ENOMEM is exactly that.

I=E2=80=99m not sure if this actually counts as a bug, it is indeed a bit v=
ague.

And, including that fix as well would seem to go beyond the scope of this p=
atch.
>
> How to fix that? Probably a sendmsg flag saying "do not increment
> on ENOMEM"?
>
>
>
>
> > base-commit: d7125270506fc835861b11c289d2202fea9fc777
> > --
> > 2.43.0
> >
> >
> >
>
