Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.133
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797404628;
	b=CVKZ6Z5VBcxkAiusTc1BUjHMcdn92TBEREKDRytxfhKI5OyZxO8fglmUhPxe4HgZ34MI
	 BWfb55F3nea3YjWsX5Rh+cojp5RrjruGS1kaacS2iwQEuu/UYbihlgvbdv/rZv9e/VY6R
	 kpTANg7pOrhcJFn8uW46n3Sct7gh7jZoh819LpUdGEduC0kndJmZ9Zcz86g4aLqdZXKxN
	 MOxBzzRb9tf1nPTg0SGZScuJL3bdePGmL9y8e917g8Ea5dk+HqoDdhbNkQnFSAWDxBVxg
	 RlTSPsF7GJjFzttOXXE1n4gBzMvqbgiGaiEomyMhY7MERezenp5VPTmljwYGnkjBTHg==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404628;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:Subject:Message-ID:To:Cc:
	 In-Reply-To:References:Date:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=vLJM77+7NGmF7PaJQPjhmLCR/WDYQwQAh4xz/vP4DiY=;
	b=aY9/DK/lutM8Tgd0+1l90ZDuy+VBxOdKbVqIQaqod9AZue5da6EnJT/TIQlmFdMslhvY
	 yFFXfh+mk/1uC1mJ+CVVnfHTBTDJ+JyOAJ6g6BexkSbMMPR/NjK8gBkaN6JFBZQ595sUy
	 LAuOANzFckRXxWjVfuD3P9d/mhys/iHWOG9w9aPsVLsDk2ueVwBLbh4xg7nTatcEpEByS
	 kAxyhLHZxQFrPntpvzV+h1UX46vPmOaIrXA5eW3Pt4xDUhqYeZilIVC0j3V8zw8s74VXt
	 a7b63r9v/lAEJJbpE2ZyLBYWnsCqyq8OYy9tkUwODZkY0UjCNVkUkcZdh2lQ5eTwdbw==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=FevgwzBs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.133
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA12F606A31D
	for <virtualization@lists.linux-foundation.org>; Wed, 16 Dec 2026 07:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=FevgwzBs
Received: from localhost (localhost [127.0.0.1])
	by smtp2.osuosl.org (Postfix) with ESMTP id 638F1400C0
	for <virtualization@lists.linux-foundation.org>; Wed, 16 Dec 2026 07:03:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: 1.575
X-Spam-Level: *
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CXgSykAvtUlT for <virtualization@lists.linux-foundation.org>;
 Wed, 16 Dec 2026 07:03:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 845E94009B
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0 smtp.remote-ip="2a01:111:f403:d405::"
ARC-Seal: i=2; d=osuosl.org; s=arc; a=rsa-sha256; cv=pass; t=1797404626;
	b=pY6qZNNbemczpojH+z/SvSktIoqtMHhVBiVfhTtozZm17zPWkFtuPrf5kmnEHjocY6K4
	 3vgTwu1x4fE7DYB7gcRK6xMTVhGl8MPh/VHYsqQyZrWCT2BsX2kg5iRBtr1VwhTyCqnEE
	 zYVfdAJf7R05PLgpiOHzsZnv2jrBCt6jdkunPG8sdDHOWLGp7XaamCPl7uC1M0SXprJQX
	 KVK1xt09hGXsr33TE6xrhYZ52yVKAzogoi0sOcXgJGIId46+2dS0N/CW2CUYgCyuTWHy7
	 KBJ5aH8FOGi5bqO/0W+2jUaM56VpXhn/UOD2P8Jv9wqmThnA5cxhBoH3cQZd7x282Kw==
ARC-Message-Signature: i=2; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797404626;
	h=Received-SPF:DKIM-Signature:Received:Received:From:Subject:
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
	bh=vLJM77+7NGmF7PaJQPjhmLCR/WDYQwQAh4xz/vP4DiY=;
	b=RNfsD8jm8ZTVCXm42wYc6nvTf9CL3zuLyRUiEiZvWsnJIhXoL3ZoB8GAHOCjH8g8Id6o
	 BJ/1u95hTBmAWfp2WY/AsVbS+n0FXciZ7Bb38rwftziSoU8sxm9ThzsNkv4axM73xW2Su
	 Q3QGDlh9vbh+BucSZLdFjGiEuutVudXiW+ZkVOLbUOzsSlBdbjtWtvXsGABLDrvloRhOi
	 JZnxPZ4GfEEH1gSQCVmnN8fPtKhH7KVqXjMuA7PK/yEJoP2eqlkwnhpGwRePZvvZ02bUn
	 g13ewZDSHoOVgxnGosUh2N/HNfeKXkOvhQFSXKqqURvzSH4NgbUXV9sd5+Dj2KgnBCg==
ARC-Authentication-Results: i=2; smtp2.osuosl.org; 
	dmarc=pass header.from=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=FevgwzBs;
	arc=pass header.oldest-pass=0 smtp.remote-ip="2a01:111:f403:d405::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d405::; helo=ty3p286cu002.outbound.protection.outlook.com; envelope-from=fan.jiaming@hotmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp2.osuosl.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=FevgwzBs
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn190100000.outbound.protection.outlook.com [IPv6:2a01:111:f403:d405::])
	by smtp2.osuosl.org (Postfix) with ESMTPS id 845E94009B
	for <virtualization@lists.linux-foundation.org>; Wed, 16 Dec 2026 07:03:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KNJRwiiUrlENFjw35wvdJV+ZuwXOd7oZqqNRTeHOBph8o920l+o1FwhQfESv7VkUrpXg/yVtuq2Z17e8y1vsY+CKV0uY+Yy2hKHMXAu5OPO3xLkKnOlZE3pYUktfScDfW/d4QH6u5ZDZtw3pC3+H9dViZihD2ASN8QFIebF+Z+XBJWcZiXFGL9UxavLipn8VGikW22oU/SvWXZjdwBQpDc+iJcE9P4ylZqkrXfVjFQPcskWND6peQhOHoyTchkHhGlHBkV1TLAYBhwaboTe4gbrc1f1q2KO1jB6Zy0yWqCmMCfWx0Mp1DocWWAzoj99OXTbbBp0acCVU3dzgajEOiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vLJM77+7NGmF7PaJQPjhmLCR/WDYQwQAh4xz/vP4DiY=;
 b=CaRZnsp/nCQoucByFXjayEQCNOKGli7/Y3cg7pEenmcoRS7iznC6WGi0tQMPWxsgxw4oAhg4TsLLAQDqtXtf6+gxmgKycwW1h3ksre7FNmWLRPob8yuccKpCrDE63/qutdOrGLun3li+fNFAsSdPTDMsCfg9OjoGh+BjpBDVGQhuHqpy7+EerSH0Xj6cIFIFk2cEMRyZ3S140O9VKFFb1Z8aLoXTbHLOdEeiOMB+PW6VTUDzR1ru395m7d7Y1meQFEKx9KNfAcvurnRcn4/D0ByCJ/j5PKpX0U7LE93y4cYMcJqGa6AGEXcgjX8HAZX39l1iIJ+inoL7DIbBs+ucmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vLJM77+7NGmF7PaJQPjhmLCR/WDYQwQAh4xz/vP4DiY=;
 b=FevgwzBsQvcWZc55uqZDOy0BHbbeca3wz7zCL/v75GrQLz4Vy9H0XRgXJ5K4y+ex4TJ9Bsa13TkIQ/IboDjo81GH2fUajBF5bFcDt1MZ9ztpcqvCzHb+jCwSz0IpMt5QQV/ZKdCPFWfbilalqDVUXa+qUNedaDrvqGoGPy154s04j20e6Qk8L3wbmQArlBVJWUj0l/kGyGtdlPafHCpjg+OVXA3WAHjeHk3y/8lY7oVpSkRnhYdifBqOx7XSdC3yhitRT3M9BZ41AyIYfQZ9+BHa5prARkYRricI34saw6ZJLXfrBvpGQilGmW+BWu/9ICmJlEoGcPPfhczsn8H/eQ==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TY4PR01MB14107.jpnprd01.prod.outlook.com (2603:1096:405:208::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 07:03:41 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 07:03:41 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: unsubscribe
Message-ID:
 <OS3PR01MB1025172057DB75F13A2FC8D76E75E2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <yu.chen@h3c.com>
Cc: <virtualization@lists.linux-foundation.org>
In-Reply-To: <8864e1738dad4260a65f7c8d14971e81@h3c.com>
References: <8864e1738dad4260a65f7c8d14971e81@h3c.com>
Date: Wed, 16 Dec 2026 07:03:37 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-ClientProxiedBy: TP0P295CA0005.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:2::8)
 To OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <01b44ab6-55dc-4b37-834e-8cb6f65c5413@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TY4PR01MB14107:EE_
X-MS-Office365-Filtering-Correlation-Id: 86402750-4a6f-4501-d27e-08df5b42b6ff
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|55001999006|24021099003|39105399006|4140399003|25010399006|25031999004|24121999003|6090799003|20031999006|8060799015|22091999003|5072599009|19110799012|15080799012|24071999003|23021999003|40105399003|25131999003|56899033|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?ZTB6bXAvSUJTaEkvSW5aYzlVSXkxL2EySkVKTmc3OCtEcWkvZFZJZlpWWFND?=
 =?utf-8?B?M1ArR2VXenBaaDRnd0xqdW55T011MHBOcmhBVnlLMmttbmY3WnRiSEdqSDhp?=
 =?utf-8?B?T0tBZUQwN2dRazBpWDc0c0hZRCtGYnNOcDZQdkFYTmVLV2U5dm9sOCtNME5U?=
 =?utf-8?B?OHlzNDB0akZqZzJVT0NaRFRYK1RtTUpKU3p1c3g4RDJyc0FBTEdneXZzVlJm?=
 =?utf-8?B?MGc2cUEyNGZid0lNMjNTQllIT2xkWERqckFyVDRRYU5YQ0tXb0szakxVZFQ0?=
 =?utf-8?B?VzFMY1VCV1U3ditlTEp2SEgvaXQ0WTFYZ0dsaWpaOWdSWksvcjVGZ0hwMDFs?=
 =?utf-8?B?TWw2ZWQwOFB6dFlHMzNrNlZBZ3U5S24yNXp5ZGd6RHhKd1ZzeUdSQmQ0d253?=
 =?utf-8?B?K1I0WjhzTHoyeDJNc2MzT2NNSjdkWExCam9JMnZJNERhdE9xdkNkdUxodlY0?=
 =?utf-8?B?Y3E0L3hTR1pyWENYVG0yT0lzclg5c2Nzc0ExR3gzUVA3dXJ2SXlvUkNReHhF?=
 =?utf-8?B?aUwrUnV4SlNUYlJkS0lYMGs1NlVRckVXb1lyaDVxOEFTc05RekFlVURIZGVO?=
 =?utf-8?B?TFVkeU8yVFNRdzY2OVBPcnEwT1EvNzViY0FSeG5WbnovTmJNVkpqZUtzTTY0?=
 =?utf-8?B?UUJwRS9xMmRKaUJqMXZxWGlYUXgwcVdiZnYxbHR3WFVDcjJhWnFQSzBNU24z?=
 =?utf-8?B?V241NVZpRisyUTRiMDhTdGkwZ08vTlQvS1RoTmNXbVd5bGFNUTF6clFrUmFo?=
 =?utf-8?B?ZnNUR2NnYlh4Y2xzVXgwU1NnUEtzZm1HRGM5WlBHVEJBckpnRnVIR2VIUmJt?=
 =?utf-8?B?RVM4WmVtZ0M0ZXBKVTdTRnNIK2ZJTnl0S3Q3SkFpUnU1SHh4dEtlR0pCMUJC?=
 =?utf-8?B?cENXVDkzdjVhUklzSi85M3F2dzZ3THRuTFM5UGJuNzFVeEF1Q1lielZxNC93?=
 =?utf-8?B?anY0d0ViWnVKODBqR3FmSlh0YnN5OXVCN04yZDhqa0EwWTE2WnplT0lrWVRw?=
 =?utf-8?B?QjR3eGpiRERIamlEcUp3dVpUeTluSjdqSkdsZWhuWUVuTU1STXIrOXVka1dY?=
 =?utf-8?B?VVQ3VFpZK2hNb09ucWdYN1F0TUVnNXdXb2c0bGJqSVhubWIvMFoyQmZIajFo?=
 =?utf-8?B?WjF5dVBjS2JSS0paQzBWS1lVWDh4ZlBrNzVjbzEvVWRQL1A4ZkNUZXBnbWRB?=
 =?utf-8?B?Znc1eHFOejdhS3JHZVJETnJnajBHK2xYdVY4UVhNYmJHcitnZ1ZMN09uSzJQ?=
 =?utf-8?B?Q2ZzZmVwVDZkMnBWc0pIOExIY2E0RHFzSTJPTTd3Qy9rcXZrZGR6SzRpeG5u?=
 =?utf-8?B?WjQySDB1bXNvUlhlUmlmcG9yVUphc1pnWGIrVmdTY3N4OHFlYkFmUUFYbFRY?=
 =?utf-8?B?b2RwNkRlZlRsS0FqMzNhTHhiMGRRazBCMHQ4Y0djc0RhUmRrWXNuOThwdnZ1?=
 =?utf-8?B?QmExSk1QMktaNjkwcWZlQkJuZXh0NEFpYWJjb1VuQWJqL0NNWER4RUVUTlR4?=
 =?utf-8?B?b09GLzBwNVpXVWpiWWZBY3B0Ylo1T3FOaFA2UDdibnBoN0J6YlJCeWIrRVpq?=
 =?utf-8?B?aW81QlFVeGtwWmFNTUhLdTlud1FRZENSem1WUHAvY3BwaU5LZ0FUbFppMmNO?=
 =?utf-8?B?b1ZJY3NobEdSejNLVDJpM0JyS2Jocnc9PQ==?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Tyt6L3cyaUpkZVZFY2RTaGtqK0IvaWlUQWZoM1ZZanRhcFluVVZxR20vdzZq?=
 =?utf-8?B?ZVRQLzVCaCs1MFdMbnBLMUpEUHp5WTM0R0hmYWIyV2ZLTDcwNjZ1WTZxeGw5?=
 =?utf-8?B?L0FSOFpKM2lVdll0U1VKcTRTNzJyUGpiUkFxU2FCenhNZDQ5T3dJMjh6Nndj?=
 =?utf-8?B?by9iRGFyeVhjUnh5THpQb01XVHUvaDN2MndiWHFaNW1NZDh5bEpvOUhhcGhv?=
 =?utf-8?B?TEs4NmVrSEVjMVhNQXMweG9HTDRJbk0rTzhTRDlaNllHbTRCVHdCRHRYRU1i?=
 =?utf-8?B?OWQ4cllpQ3hMMDRibThiTm5wdWtYUHhVVStsallxMndJNWd3Nnd0SVVrUlh5?=
 =?utf-8?B?UjdodGZwMlZoUkpSOHNsNGxPbm1MbmJXZlVUVEEvUlNOdlBlSmp4cUduTGJs?=
 =?utf-8?B?aC96TFFaNDAwS1drL2YxeXFPQzMvdkhCN2lxT294dU1PbkVlNjlHdjRQeDVp?=
 =?utf-8?B?bHprZjhGRkFwcmVmbHMvSFY1b3ZWVjJRSXRVMzV0a3VqVjBGV081OERwZmdW?=
 =?utf-8?B?K2tRTDl4azREZmEzVi9pRGRQRU4ySnBZNVdqOGo4YkVQclAvWGtIYWNiUWVi?=
 =?utf-8?B?QUFuNVM0b0JQUmNnZldibCtFVmJFQ2JrQVlmVWhycnYwRk41VXAzZjNMNGdN?=
 =?utf-8?B?NVhpaWxENVZnRUlDYURieTUrdmllakhsQWhBNnJQaDJXRUIxZkhyTUV3cVFk?=
 =?utf-8?B?L2ZEY1d1bFo3N3FkZGo1azlUVjRGajgzUW1XUmM1WVRIRXBXUWVlTGovdVJw?=
 =?utf-8?B?QjNHVGJTUERKYTZBN21LTTNJKzdUVC84eG1TVDBLN1lMOFdtTmZ2NUxnbFJM?=
 =?utf-8?B?dTk2TFlNY0tQTFlmOGpHNWpXcElTMWdoc201ZWo3cHNPZmVsQXpLdkVSS1VS?=
 =?utf-8?B?NzlxQjZHMlhrZmhrTXJWcGNnbWJxWlB4Zk9tN0FvejN0V0hUc2w4RmR6VEhq?=
 =?utf-8?B?TTA3V1FIS20zYUprUzlnNzkvRzJqK3dIVVZvdUJ0ODY3QUE2Z1VPY1VheEpE?=
 =?utf-8?B?Z2kwMUlsTXBBZ3pnWVpnUlJ4OVB5cEpnSnByNHFieEVZVWQzMzRteGNEem9o?=
 =?utf-8?B?MlpXaHR1UWVaUEIzTkxCNFdiSFhpcUNuSlowVS85eUd5anB6bGFlTGtPTlN1?=
 =?utf-8?B?MkhzZXF6aXJFeUppMEZ5VmtVSFYwUnFoQnZvakhQSGMwNmJyNUhBTU92bEZQ?=
 =?utf-8?B?ZElpU21NS0hyelkrYTJpT0I1WVBobGYxc0srVWFhcTd6Zk9ReHJjNTE1QWxw?=
 =?utf-8?B?WHp0VUVwRXNzTW05OFVhRENNQ3BURjl1dmVkQ3VYcnQwcXZ6eHJkaEVyT2Zq?=
 =?utf-8?B?cSs1ZUN6RW8rbFArUkw1L0JuamVhQitIbWZJUTVPSTJWd2QyZ2dmMHkzMUl5?=
 =?utf-8?B?eVBMb2RXbzN5NEhJWWFiL291aFhKdStOWWR0NEVCQmdvRDQ2eTZqTmV1SkVh?=
 =?utf-8?B?a2ZKbm5hcmJCSXI3Y2RlcVVwc0dheWEvK1NtMFV3UU9wN1JWM25oT2VDeito?=
 =?utf-8?B?QUtiV0xFeHNGYWpQSDBJK3pTVnh6K2dIcEFLbVNMSnlMdnp5V1F2SEN5UktZ?=
 =?utf-8?B?aFZIeWpaRTRQaUhGVzlmczVqT1VLWk5vZS85ZFM2bFAwMjlNcjdHMmV3MHdt?=
 =?utf-8?B?OUdIVDBXMS9MZ3RzSlpDbjl6WnR2S25lU0trakUzalN0amczM2lYb0JaaWpk?=
 =?utf-8?B?Q1VVeEJncHFGZk8yNzBTa0R3NHFnVENoMkl2QjVSdTFVVzkyRXZaMTVlSm1G?=
 =?utf-8?B?SFd4NHhjSTB5eXNReFNTLzV4bzROUnBhRWJ3bFJmaGduUlplTkpzdEhTNXRO?=
 =?utf-8?B?Umh3NEYxdmVROEdzYm9jM2hTM2V5VHQrZTZ5cWkzWGg1R2RLUnpvQmRuMmFY?=
 =?utf-8?Q?IiAsLjvpF3q4n?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 86402750-4a6f-4501-d27e-08df5b42b6ff
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:03:41.0257
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB14107

VGhpcyBpcyB0aGUgbWFpbGluZyBsaXN0LCBub3QgdGhlIHVuc3Vic2NyaWJlIGFkZHJlc3MuCgpU
aGlzIGlzIHVuc3Vic2NyaWJlIGFkZHJlc3M6IHZpcnR1YWxpemF0aW9uK3Vuc3Vic2NyaWJlQGxp
c3RzLmxpbnV4LmRldgoKPiB1bnN1YnNjcmliZQo+IC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KPiDmnKzp
gq7ku7blj4rlhbbpmYTku7blkKvmnInmlrDljY7kuInpm4blm6LnmoTkv53lr4bkv6Hmga/vvIzk
u4XpmZDkuo7lj5HpgIHnu5nkuIrpnaLlnLDlnYDkuK3liJflh7rnmoTkuKrkurrmiJbnvqTnu4Tj
gIIKPiDnpoHmraLku7vkvZXlhbbku5bkurrku6Xku7vkvZXlvaLlvI/kvb/nlKjvvIjljIXmi6zk
vYbkuI3pmZDkuo7lhajpg6jmiJbpg6jliIblnLDms4TpnLLjgIHlpI3liLbjgIHmiJbmlaPlj5Hv
vInmnKzpgq7ku7bkuK3nmoTkv6Hmga/jgIIKPiDlpoLmnpzmgqjplJnmlLbkuobmnKzpgq7ku7bv
vIzor7fmgqjnq4vljbPnlLXor53miJbpgq7ku7bpgJrnn6Xlj5Hku7bkurrlubbliKDpmaTmnKzp
gq7ku7bvvIEKPiBUaGlzIGUtbWFpbCBhbmQgaXRzIGF0dGFjaG1lbnRzIGNvbnRhaW4gY29uZmlk
ZW50aWFsIGluZm9ybWF0aW9uIGZyb20gTmV3IEgzQywgd2hpY2ggaXMgaW50ZW5kZWQgb25seSBm
b3IgdGhlIHBlcnNvbiBvciBlbnRpdHkgd2hvc2UgYWRkcmVzcyBpcyBsaXN0ZWQgYWJvdmUuCj4g
QW55IHVzZSBvZiB0aGUgaW5mb3JtYXRpb24gY29udGFpbmVkIGhlcmVpbiBpbiBhbnkgd2F5IChp
bmNsdWRpbmcsIGJ1dCBub3QgbGltaXRlZCB0bywgdG90YWwgb3IgcGFydGlhbCBkaXNjbG9zdXJl
LCByZXByb2R1Y3Rpb24sIG9yIGRpc3NlbWluYXRpb24pIGJ5IHBlcnNvbnMgb3RoZXIgdGhhbiB0
aGUgaW50ZW5kZWQgcmVjaXBpZW50KHMpIGlzIHByb2hpYml0ZWQuCj4gSWYgeW91IHJlY2VpdmUg
dGhpcyBlLW1haWwgaW4gZXJyb3IsIHBsZWFzZSBub3RpZnkgdGhlIHNlbmRlciBieSBwaG9uZSBv
ciBlbWFpbCBpbW1lZGlhdGVseSBhbmQgZGVsZXRlIGl0IQ==
