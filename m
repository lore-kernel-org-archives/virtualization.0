Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796063136;
	b=H3Zo22oUSoWzAVdbqL2nIH1AmFBvCXcDL8s9Cv7uCyj25KfIMpmbC/1c23/nvjGuykyY
	 ISp9YufTJi3zK1hV0E8Y0c+zlj9JsZ9YgZr08lnjr6lkQWG7rRXHEfa7pKds7JhyWtAIj
	 YKvfrCZRtbjfX35rySjVzgHb8vL7v+yKO/hCEdpFU316edZ9tEBKET6USti6uG/8njMJv
	 AiI0Z+kju+ZZSLCdxLPO3U4Qj+h/FmDdN7JKFTbVUJ/6YAyDai49QN+6YuS/uHIxb92Os
	 AamZzBYGLHsVn/F2jro0mXhcRZiPNivgL4eGknWmCf4bsBoaLTayJTuFZ3h6RsmpJQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063136;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=pDHRcls/3R4OUwNk8ZD805lUtzTmFH9Fmh0EtloXEdo=;
	b=u+DUQyj2iCGVS0zzdXO3o0LV4Nm55crB/I9tOVB+PYQU1yyhkKiNyz4yfl66b+nDRJSc
	 GtniQIoJuxQarFmiyqQs9Jf8thMdoyf0co1l0zsGis45r2TL1hUuzW9balSzT2S68hw33
	 g64KKvoF6mzXs5I4mBxn+4PO/9lROrRV8WZWXcKq813ZryBwVZhlaYfIJNCYBfTzYpaoO
	 NbxEgVZf8S0CY9Tw1a4Xo6LSfvq5H34A6H73CaDTjcBeHl/qaeOn+DfgJsh0xXhUEkgr9
	 1KUruRaq+lkyGV2CuYSiBdo++3S97KmaZdiB7aEcDHRFVTZb/F2y0KJaVI+lb9kM4Bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XqxRt1VO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.19
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012019.outbound.protection.outlook.com [52.101.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BD6606A320
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 18:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03BD6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XqxRt1VO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZybZc7gDysG6LgQ3+osF8AB06/hWRos0ESWjhlkPc840nMXq3ED1MJGBjo2DmcO1oNlAFTnE0NHgqXhdz5w2bzEq2DLxRZvrLrr1Sk7xN6SgDUhFysqcEyRct0qEimAeUbpgtz/ECS+002ABveHYLmmp58MSwXG4afMmE15Gi1FBWCtsGP7QLX66fxK0ADDSBQQ7Qdq62r5kkuWHIPzwwy03htjWgTj7MymgvMiK7yswS0G+/C4Bk0HAlc3A/lR4+eRAAPEDp1AN+BEgKG2kkitzeYn8nPBYL+Kx+8ttavFW5F63aLZivEt3HgPgfs91YNmLO65gA8RQTThtv5WkWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pDHRcls/3R4OUwNk8ZD805lUtzTmFH9Fmh0EtloXEdo=;
 b=N7AB1aqyYZU6VEHQnY9OOn+uQKdhKvQ+qAwZ6SUkWbcik1swZkYvyL6iGk8HXRXTI7KYywGR+8nnbtNCbbGhhQ3PJKBWFZlpjuiPAsamlg6KBHlF4H2z/Zfh0kBkJt0kla0Xc7MnpZ+PEGItKMMTX+cIloRPPhyUucwgOV8hpvS+0cfg7H8MnX0QH1UqrOpVlQVkw2LS/cus6wWH/fvcjmQ1618unIWeWwRV8tUlzerSheKX+Ty5vUlmqnDSBVmb01P1fJrVIsFnzpPl/XGFtS06UpQ56vsMw+JbGKdKPSFs+SCSpDSncPI6gu7azfnPeeFkcmpKaPmQIHNnv5GkUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pDHRcls/3R4OUwNk8ZD805lUtzTmFH9Fmh0EtloXEdo=;
 b=XqxRt1VOw8lol6LCVjwgpD/Eef1Kq/cFe9THrZrVupS40WEbf9enQNBmEVcp0ePO0ytei8RlVCtsfvr3bA6bHmy785sDKtgoQxJ5yZE+7On6Pent/ESYk9Y26AMgzPbE3l6tcem8FE2sUW0FrucqOgXvCj3a+2qac2tdx44RPeGJj4bKA0hVYrLouQEamjS5lj7Z5kn/01mBtTPX9td2xOuksT3PpfHjHeZPRs1tnjbepbckmM68n06VPu82A4LiTyAJPzRT1AHI52meXWKCuViyiXaXPR89pBcOwvzWkGbDJX1pQPZVWEgXu5muZGqXuuUxR7sfc+74qM9Rc9Z2Ww==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by MW3PR12MB4347.namprd12.prod.outlook.com
 (2603:10b6:303:2e::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 18:25:29 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 18:25:29 +0000
Message-ID: <847d703c-2a77-46d3-9fa8-365072af627f@nvidia.com>
Date: Mon, 30 Nov 2026 19:25:25 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] vhost_iotlb: bound map allocation in add_range
 breaks vhost-vdpa on hosts with fragmented memory
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: "eperezma@redhat.com" <eperezma@redhat.com>,
 Linfeng Sun <linfeng.sun.dev@gmail.com>,
 "virtualization@lists.linux.dev" <virtualization@lists.linux.dev>,
 Jason Wang <jasowangio@gmail.com>
References: <0f51918f-88c9-4930-ae5a-616bbe73e7cb@nvidia.com>
 <20261028085839-mutt-send-email-mst@kernel.org>
 <808a6e4e-085d-4723-9489-f17f023949c0@nvidia.com>
 <20261028110041-mutt-send-email-mst@kernel.org>
 <ffef2498-eaba-4349-bdf5-7b035052ae80@nvidia.com>
 <20261130121224-mutt-send-email-mst@kernel.org>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <20261130121224-mutt-send-email-mst@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0182.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ca::12) To CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|MW3PR12MB4347:EE_
X-MS-Office365-Filtering-Correlation-Id: f9efd6c5-e380-4626-621e-08df4f0f4fbf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261022113327099003|261009223027099003|22082099003|18002099003|11063799006|4143699003|5023799004;
X-Microsoft-Antispam-Message-Info:
	DgBfl+PrMzV1gSoKw+qVAKYBUbaEkyqZ/nblA7lx4SdADEMb5i1nphsVlC/AyAhgBPqaePRoHcoNhcHwsFjcUCc8uqSL95iR76ebpXlbzz4GullBEKTPIy4mKK9gKIiJWHYHhQoIdjZGcGwShcO1X9VHCrK5ZAvQn4m4IktPEFELsJ0Ig6YMRPEAuQBBtNcWF1tJJhb/57DSnQ2+ZFtMNN8zuHmyUAshyo9jqwDlfSBGsya672vCOVpC8CUln1SdE2KypoxueYLbrJl+hnh4Qv5Nv84TVvaxYKVFIe8ySIHQp8v0QDE/cJYpvVDcuhpYe1+LCHFlv2wL8PDl7nnh1ohp0sPIV6p8BUskZBO7SLt9pdJSTcp/RuaG6xB26C3gIAXqf1mrEwkoSmcj/OU/Gdl2u/frkLPeyyPloN12CbnlFvcvuZFAWbZfTrEcXlRFdhYxpKnI34Tn5ZJyYlqFJxTvDuc3auUMzVi1HzsOap2dqaUMAg+YgjL1MmwXAbZoNggKlgqgbP8SzFaWo+mjkrsrwD4jYcQg0LzBmbtCxW4PRQbIw+yRkL1McRl0HYVFNuai89fBSudKzGAiKv/Y5Ur6ItHtxLz+fHjL9bAzrcydcwdVn8SVN03V2KF4A96CFNNU+cp0kUwgzu5ZSUJzBU8k1fZykmbjQuiDH0mTODU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022113327099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dmF3c0lWZzZJM002b1lkR0l4UDJpTlRyNWxvM2VQSjB6NnVhVXlnZ00rbjdn?=
 =?utf-8?B?UVFHNXdKZzRWRW5BMVlTWTd4TEVzOXNPOERrQjJUaThWY2Vkd0x2UzIwWW45?=
 =?utf-8?B?dGh2RXVKZHgwMEFEbnVhcXNOS3ZPOURjNHcrT1JGbEdhUG16WEZoSXQ1ZE13?=
 =?utf-8?B?dUM3bnJnTTkzdVd0d2FWNzJIYkMyK1RlenpPZzZkV3hLVVU1MTlZZUhjWFpx?=
 =?utf-8?B?azRxZzFCeTZVdFE3WmtFTE1wZU5qMDBlVXhNdnJEaEt6eW0rNXpmbWRFYkNL?=
 =?utf-8?B?UWFOcjA3L2d5M2tjVkNaemhZUGxrTmpGaVJwdHJCR2lGVUFETVZQSzl5eVpI?=
 =?utf-8?B?WENsekRBYUlWbGZFQVRMalJiS045M3dRcWU0ak1wUkZGZ29wMk1LcTRwQ2My?=
 =?utf-8?B?K0ZvL3BJRHVBSjc1ZDBjcUxYV1VoelJsUGFwclozbGkxdC9NU1Uxcitkem9F?=
 =?utf-8?B?OTJrUWhmQjJYNjkwK1NMOGdoL3dQMkdvZ0pkeGhrb1o5NllGRkNoek0wNGlF?=
 =?utf-8?B?OWMyNkZTaTkxVnl1MVBkRXBXdVcxWmNQOXRGMEttUUxPa0txYkkyd0VZdjk0?=
 =?utf-8?B?Y3hESTBUWThMRmVvOG02NTA4alNXaW5JeHlDbGp1bFE1TGthRHNUT3JNRWtF?=
 =?utf-8?B?QlZNWGhGcXNISlJaODFxaUJUd0F6OU4xbkNLaUdjbllzTnJ0Wk44azU0V25U?=
 =?utf-8?B?aFF0YWFaR1FBTDQ5aE9mNkFjazZLUnBVWDhKa0pJMWNtRDJ2SjBtTGFCMG1G?=
 =?utf-8?B?ZmhFV1A3eURCaU4vSStiUStNSzlweWNhVkYzQ2oyZUxCUVF3VWtFRjZkMk5p?=
 =?utf-8?B?cmJpWHlrN0prOGkzcWVOU0F4QkFIcGh4Ni95aURZWWtwemRScVJFKzN3WDBj?=
 =?utf-8?B?ZUR5Vy9paEx6ZDREZmdnMnZFRFRJejBNQUZlZU9ZaENlTmU5RjBkRXRuRzJa?=
 =?utf-8?B?TG1xd2xjUlVMTnlOYUkrbkhVRU5JL0lkeVF5QXBlWXZScmpyVEJIak4xZTE1?=
 =?utf-8?B?cjFLd1ovNDlQcVhyR2UvUmwwNVl2UklyTno0MFhyTjRvOXFRWlNEZVVWR2ZN?=
 =?utf-8?B?RUpscmpjb0J1V25qdTdYRTNNRlFDQ2F2Tm96NDlJQnl3UDZuYUtDZWdYSHh1?=
 =?utf-8?B?bFYvaTBmbEFaZmJyTlRRZFZIdXlReklMcUw5dDJzSlZ4aWhJU0RJeFh3cmJ2?=
 =?utf-8?B?TnFBbVV1blRlcGdoK2JtMzNSd0s1bXhPNEpaQm5BVUFWektxTjM0SjR6Wm1x?=
 =?utf-8?B?eDBST3BEcUxlNFJxMko5Qm9JUndaYjFlbGg3SE9SZFEwcmljemxZTmZtNXJi?=
 =?utf-8?B?b2k3TE5rNzFjb0pLcWk5d0dLdmNPUXJmU2NnSmJFTjBaakpBWGV2WG1jbjBu?=
 =?utf-8?B?SWVsaDM1azdYbURiLytMYTJablJQdnBwNE1kWnB2bDlKbVo2VjB6MmhGV0lO?=
 =?utf-8?B?LzZERkFodmttZDNiNnJtMVlQRXMwS05qZ3k2VFBHQ0F3OGFDK1czNkVzc2I5?=
 =?utf-8?B?c1A3NWdIQVRILzBUcGxXMUVDTXl2V3dTcGxVbTZhaE5qLzZUSTIwbGIyMHh3?=
 =?utf-8?B?dWZOb1p0eUdpZUhLS3laQTkvMUN3VnI3L1BQR1RJaFdIRW1DSnEyY1BKVzM3?=
 =?utf-8?B?cjVHRmxrK0FOOUMyRUJIWEFMUmZmRisxRW9WN0o5Y05xNEhJVXNZTmo4aHBa?=
 =?utf-8?B?cVMybGVPdHd6OVZDNXNoSjhkU3d3QU1zRTJiTThQQmFSTTA1NGhudERHaXYr?=
 =?utf-8?B?aWN1c1hpVnpsbUdJMFBoTmFvVHJnc3B2bnZaVUdSQ0Q0c2xEdjduL20vMnNR?=
 =?utf-8?B?dUxjS09qNlowNk1FYmkvU3R2ckt4akwwTURiRkl0aDZMNGJ1Uyt4K0xSN1NF?=
 =?utf-8?B?b0pZekswMGtLaVUrbHF4SVBkUUhlQ2sxTkxtT3NBc1N1bW81MEVNWlpVbzg5?=
 =?utf-8?B?VWg1OG5VcDZUbDRWenJ4UVFBWGp0RjlNUWY5UUFQbXB4ZjNpQ3JSL0VEMDlr?=
 =?utf-8?B?L0FvdTFka1ZhTklpZE13OWJzdS8reHhSU0lRU2NGbm5JelQyTmI1UmRORE5B?=
 =?utf-8?B?RVpQQmY0RnVKUXhDdExsWTBSZFZFVTE2S2hqT1hySGlrRWx5SzJyRVBlODAr?=
 =?utf-8?B?YlZLVnNhMlFyYXFyOWxWb0xZUmtreGJQSVlieGNWOHk4c05wTGl1b2t6WjNG?=
 =?utf-8?B?Q1NJRFZTZGwzSmg3cm9jK2RvMm9SRFU3LzVxYjhFNHJ4WExHMkhjU2tKRVR2?=
 =?utf-8?B?clhEMUNYRXpsSmQvcGVrcDdvZVpxUm5YMUFXOFJkNzFKMHZ6YkNtUWdTdkw5?=
 =?utf-8?B?dzRELytlMjUxajdlekUxRkFTREdqSlZpUlgwUm43dXBNSER6UUxEUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f9efd6c5-e380-4626-621e-08df4f0f4fbf
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:25:29.5213
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4YmnOIbVTUNxUkecwid3Kv3WnNFYVrLsW46m7ZOY1NrKxmlJbFrivRAQQ+gEhlxvCk0yOBn7zYqNB6erypoXnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4347

On 30.11.26 18:16, Michael S. Tsirkin wrote:
> On Fri, Oct 30, 2026 at 02:47:13PM +0100, Dragos Tatulea wrote:
>> On 28.10.26 16:17, Michael S. Tsirkin wrote:
>>> On Wed, Oct 28, 2026 at 03:46:05PM +0100, Dragos Tatulea wrote:
>>>> On 28.10.26 14:05, Michael S. Tsirkin wrote:
>>>>> On Wed, Oct 28, 2026 at 01:44:30PM +0100, Dragos Tatulea wrote:
>>>>>> Hi,
>>>>>>
>>>>>> We've started seeing regressions for a while in our verification CI for
>>>>>> vDPA Live Migration tests. Occasionally the FW returns a syndrome
>>>>>> related to invalid mappings during device reset.
>>>>>>
>>>>>> We've narrowed this down to commit 1ed35ac7f3fe "vhost_iotlb: bound map
>>>>>> allocation in add_range" which limits the iotlbs to 2K by default. On a
>>>>>> host with fragmented memory you can get easily more than 2K entries.
>>>>>> This results in truncated/incomplete iotlbs mapped to the device and when
>>>>>> the rings happen to be outside of the first 2K mappings the FW will complain
>>>>>> because it got addresses that are not mapped.
>>>>>>
>>>>>> I'm not sure how to fix this though:
>>>>>>
>>>>>> - LLM suggests setting the 2K limit only in VA mode and using 0 as
>>>>>>   before in PA mode because PA mode is limited anyway. Does this
>>>>>>   work?
>>>>>
>>>>> Well no, we do need the limit in PA mode I think.
>>>>>
>>>>> But we should maybe  bound from what's actually being mapped rather than
>>>>> a fixed count. e.g. X entries per pinned page?
>>>> You could have many 1 PAGE_SIZE mappings though. It wouldn't help
>>>> then.
>>>
>>> it still mostly is 1 entry=1 pinned page
>>>
>>> sharing is possible but uncommon
>>>
>>>>> Bounding by bytes instead of entry count is another option.How to get this limit from userspace though? Would RLIMIT_MEMLOCK
>>>> be an option? Although `ulimit -l unlimited` would need to be
>>>> capped to some value...
>>>
>>> guest ram no?
>>>
>>>>
>>>> Also, if the entry limit is still there some kind of precedence between
>>>> memory and entry limit needs to be decided.
>>>
>>> I'd steal a page from rlimit then use that for the entries, when out of
>>> that - steal another page.
>>>
>> Do you mean something like this [1]?
> 
> I worry about poking at mm internals like this. No nice helpers
> to use? Maybe add some? At least pls Cc mm people.
>  
This is a rabbit hole I don't want to get into. This issue is similar
to the old issue when the user didn't tune `ulimit -l`. The only diff
is that this is less deterministic (depends on system state + config).

So basically the user always has to set max_iotlb_entries to some
value.

>> Remaining questions:
>> 1) Is it ok to delete max_iotlb_entries? Or keep it initialized to max?
> 
> then we need some other limit, no?
> 
>> 2) Is it ok to delete the module specific max_iotlb_entries param? For
>>   example mlx5_vdpa_max_iotlb_entries. I don't see much use for it ...
> 
> you are the guy for mlx5. I thought it bounds some other resources?
> 
It was added for mlx5 CVQ (wasn't CCed on the original patch).
I don't see why it should be different than max_iotlb_entries.

>> 3) Shouldn't the core or the driver track holes encounter due to
>>   incomplete mappings? It would be good to not give bad addresses
>>   to the hw/fw...
> 
> Big issue is userspace isn't really prepared to handle
> mapping errors.
> 
Right. So let's not go further with this. The user will have to set
the knob accordingly. Do you disagree?

Thanks,
Dragos
