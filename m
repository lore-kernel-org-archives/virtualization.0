Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796295990;
	b=YRdOS+FxfivT3mO+Fhq90xoDTSr11kaLWSghmjngVgf1cbCdrWRXoefnIz/78fOpwro0
	 d4tkmAPlc3Nyh6z8imF/9sB95JoT19GkjDodqdlXtktIeE5Q71D559JPlmBa7nVdPNgKn
	 WoTU0mUxMWwCid0cXIuIm01LYDGW2ujIQyE4xdL/B8DQ2Y+7hgWQqxxEI2pvJGNf6BK1K
	 g9GFqmBJXk3yQgg3Z9CjI2dJ5bNHeltDTxextDy5sPw4DT729Isd3mgPEr3nM9r0CEeWf
	 bSwKwWwZM7zJQoBjK1BBoYYhTai2ZaJWXHK/NXotYJt46eV9AFmWdqBbufKSxdubdtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295990;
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
	bh=Du1nrFEQsyH5isff7wtoYXJYTp9lz2SSpuY3at90QaM=;
	b=prTm7Qe9k4xY9Tsqy0rMDzL1FdHXAh78Cwk45fcU/SRmgYC702VPL2q+fiSz/Xm92zbO
	 aHwG2/TVai7LbGrTeDtZ26FqmOPD9+5NaN8sPXiSdtot0m9EkbrfxdeNeDefwP4qUAvPD
	 WhPH6Tszr+tNXGgiNZT7UP2YW9KmD6eEPzRw72ltCS90ZUyKZ37Z7PlJThX5JMCmCF9aH
	 k88mzeDC0ElW/cu4QWb3RPblrOsn+iNPxFTHcElP2ediBn9v8DqrLlnJ+rC+LtTKAwEga
	 7gVTmZzSNEYXQtDI51CQmUj3PBFgN9ALuWEOzZ4Gw8VhLxeOc5Mm7Phdx4pKZuoSrew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LpPCKLbw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.19
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013019.outbound.protection.outlook.com [40.93.201.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDFC606A330
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 11:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BDFC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LpPCKLbw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dIi1vxhWAK7ZbeUJPZtExaQoHjlCIvmgVxYT7OyZGFcYj1pAcqDL3sFEDaK5jvyyobIn0gjG4iIDE9STpwx0+0DG+DvPALNm3hw/VaeYzFICAV3dyXBuUGLh7K4XaMoNog6ZJqzV9igDCblG6GjxwfFG3mK7sxaczRN7a2K4Rvu3V+/AFnMocTfsrJ1i4vdQQqKaOUIYM6/57Uypou44rNtORlrTJN74WESbh1ovx/4lorN72npczVRSV/rjuouw8XVXAObw00sEtG5ma4e6hjPf2OyNk7ovcd9UH/WczfeBzcvzAwqnFp1yqRVlY6bCjj0yj3/pVlwiBaHc5YpmjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Du1nrFEQsyH5isff7wtoYXJYTp9lz2SSpuY3at90QaM=;
 b=B9I36GfEpvuDPimwp9v39rBLH1YS0NW0L9l2wG+KvNJifKfeHk3Yz/+0Qup15EoQ8O8IMP0iHfPawsdxyD97ng2dcLyQZb0duSUw0ZE8E9kZjIpvwYdqoAFvJhi6ggcYQcgw57ZPk6lcRN43Hea8Nvf+AWyORG1eoI+3ErraH86h2BM5BruGnuOvEj9xdC/bYcENg2f+lSC/WdMhkuNg2MDDYiAVBarqs+GRAjjAgB2KJrJlwJRoRQQUdDsCeru28/2uYN2B6fcqAcQ20Oanv+nlClZfGW4YbJsVqZhuqFccflhplTtZYwih7qftqVRyMY2Vdp2uYQQLwheZvoTaRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Du1nrFEQsyH5isff7wtoYXJYTp9lz2SSpuY3at90QaM=;
 b=LpPCKLbwUB3w/X33GPBt6jm2s24DuCRMDqGEEkTqdbnMGEGwxo+mnHke2wpKV+eJvtiMinNQ3S+Q2AFsriY8zONYhYVBac/fjmtanakpBHIRp8t+WoYV4ujVAfB8OGqGqyPy9GAz20YkZqZVOOF6egNB1qhiMVSeOM/cxOnct+FFgHwQ1j42gjgOE5om3NFq0yIt/fWDDBXNmBLBjLdp/JSZdnZfmxoq9mEbY7xuWXxK94UmcLZePff3fwn+71ZS9lEl6q7mGB0pwX3vvrWayZOz24FGDsPF/U0Mup/MXLQHkoKpqH2t0T5NvjCvi4doKCctMnREPasAaH7pWrCWxg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by PH0PR12MB7838.namprd12.prod.outlook.com (2603:10b6:510:287::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 11:06:25 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 11:06:25 +0000
Message-ID: <5b388683-636c-4993-929c-5a8b80cadff4@nvidia.com>
Date: Thu, 3 Dec 2026 13:06:18 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v24 00/14] virtio_net: Add ethtool flow rules
 support
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>
Cc: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "mst@redhat.com" <mst@redhat.com>, "jasowang@redhat.com"
 <jasowang@redhat.com>, "pabeni@redhat.com" <pabeni@redhat.com>,
 "virtualization@lists.linux.dev" <virtualization@lists.linux.dev>,
 Parav Pandit <parav@nvidia.com>, Yohad Tor <yohadt@nvidia.com>,
 "xuanzhuo@linux.alibaba.com" <xuanzhuo@linux.alibaba.com>,
 "eperezma@redhat.com" <eperezma@redhat.com>, "jgg@ziepe.ca" <jgg@ziepe.ca>,
 "kevin.tian@intel.com" <kevin.tian@intel.com>,
 "kuba@kernel.org" <kuba@kernel.org>,
 "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
 "edumazet@google.com" <edumazet@google.com>, Dan Jurgens <danielj@nvidia.com>
References: <20261202150502.3350030-1-shshitrit@nvidia.com>
 <179622411863.3305.7583263037035123914@kernel.org>
 <BL0PR12MB5505B05C081539D249C49DCCDA4B2@BL0PR12MB5505.namprd12.prod.outlook.com>
Content-Language: en-US
From: Shahar Shitrit <shshitrit@nvidia.com>
In-Reply-To: <BL0PR12MB5505B05C081539D249C49DCCDA4B2@BL0PR12MB5505.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0005.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::12) To BL0PR12MB5505.namprd12.prod.outlook.com
 (2603:10b6:208:1ce::7)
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
X-MS-TrafficTypeDiagnostic: BL0PR12MB5505:EE_|PH0PR12MB7838:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ef487b1-d533-4486-585d-08df512d7886
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|4143699003|6133799003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261026121527099003|261022075727099003|261026140227099003|11063799006|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	bexGc7UtQ1XDKkslvvxYmPyqQTLR6kahKfiZ8iWUHeA7SbCPSrFZdr7cI57wvKEI8wnRy4UYT44JnLMIjdbi8IztqkuTD1LIv7EydPt65JmAkqY6YC24C43y/jK81Uy/7g328JfkmNge8Ze9Nh+xe5jt1cddnuCaU3H0t/deAyDRRYxLlVwg6EFSpldu4CNKviZjD3fzlwzxdfzVKWIWEcTmzuCLM8na/pZyfslYv6lFjDACPESQ/a5DEhf2h2ZcQqF3aynwZsJSDFNS560M4lzTMQOYJ8z7zTfcjSiWlSTjkW3U48KgBaIJSx4VkJz6uhKG7ABUF7S8yphnXIPhd4m9Pkps5j99CysjE5qb/JyRKxkgDvUucx7mSM0lNDJJvxULxdzHzt0ZxXnYfjVfSRnjDhpo18X1LwsJjnxGIPCyo/Ql+KLjQh25cQJuzFBLZnOljqMkVOqtZpt2PFwl8ZgQUGLnR+o6BbwkLPsE5P40jZzc4/UllLX3qWlWob9REra9ZifXE5kGbJTszXtu2VrSd0kai2xgworW8QD9XhIIGdcGqHUUQx5lbYee7BmlV0xKVOnYHRcfRuDVUVvVQG0NuBNCG4et9BW4Ec6cIMTQCJ/Hvf1F/3lLmtLGHivoU/tTEb87fcoIhh685Uj0PYDfmArYG1zmYEwJmkITbo0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003)(261022075727099003)(261026140227099003)(11063799006)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c2lTSi9yMDRqM0NTcWQ4SlIwUVptaDJOM3ZwZWl4cHFhZ3NndjY4eGlNbU80?=
 =?utf-8?B?TXVZbmlMSlNDSktFWFNBdjdVT2ljOEpuV2dCc0dkSnRkRkt6SlA5TDA5OXBI?=
 =?utf-8?B?WlU4NE1DcXE5aHBzRzVuRW9acEp4Zm0zWFkwYzFQODVjSVQ0ZUFvV0lSSHky?=
 =?utf-8?B?Nk5DeVJhWU1YWjh3d1JQMFYxMEF2Zmo2bEVpQmVXV1BBcUxHWHZ2TlMvQ2J5?=
 =?utf-8?B?Z2FkRGVRdGM0V3FJaXcyM21RejIvM2x0amJZRCtWZkdLOUg5Rmc4N1pBNFhO?=
 =?utf-8?B?eXpGOUdJMk5hcERja3NwUjN2bk9qanBqeHN6NjN0NnlNOVkyL2tsVFl0UFc5?=
 =?utf-8?B?ZGNGSm4xS2JpUDNiRHBNdnhxY0JCb3A3NDFkbjNiSUpGbnVTR3E4Y2JaTmJG?=
 =?utf-8?B?NDV0TzlOdU03V3JiMTVkKzRjdU1aZVFiTmkrK2FsVlJUOGZuYzZLeU1sOTQr?=
 =?utf-8?B?NUZSRFFtRjFIbE9talJqSFZFdmVtcnJVeTlEVi85S1BoenFOMTVQb3lJU3ZR?=
 =?utf-8?B?V3R4MTJReDFBclVjRGtUY1p3dnRPRTRweDh2Y2J3RkZ2ekd4WXFrVWV6Wkdy?=
 =?utf-8?B?QVYvR0h3YzhGSVlWcTVobmhBdmRNa3BNWnQ2cE9Od3krd001WE5HcjZaSFgx?=
 =?utf-8?B?cG8zU2l1L1FjOEVpbmdKemVUeFUrSWc0MzNMK1MySmM1ZEY5N0REbXlLWFo2?=
 =?utf-8?B?YVhHdGNYbmFnK1djRmtvNVNHQUp2WUZvUnJGYXRIYkRWMnp3TnFZSndSVGYr?=
 =?utf-8?B?OXprc1pIL2t0aXp2Nmp1bkFYSFBqM01BZXEyd2xkQlQ1bUwrUEZVdkZaM016?=
 =?utf-8?B?QzlZbVlHRXlwdm5mSisxN1RhM29KWkZQdG1NWnBLNkRXK2NaZDllaVNBK1Q0?=
 =?utf-8?B?RUZTYWhXVEhwbnNmQjhQRkVKLy9RbklBdk5LeG5KZC9IcWtFcHFQN3o4L3lE?=
 =?utf-8?B?V1YwSU5YbzZpQlJaY0ZTTnFZdS82ck5EcGsvVW5qYXpQa0srNStOVWd3SGlG?=
 =?utf-8?B?Vzgwc1dRdDlVR0tuVmdTNU9VL3BpeUwzWHZHU3l3STFBTTBwaUptVDlubm0v?=
 =?utf-8?B?bGtSbzZGMGxNbUNTZ21iUkZTT0JhNXZQSHVtOWQzOXpWeElsMjRiUnpqWWo0?=
 =?utf-8?B?d0p2MnZNaEVHbFArS1crS2NWcjgvM3hPbElQSDJKTFZYT0w4R0RoMnJ1dDJO?=
 =?utf-8?B?RDBzZnVJVzhBVElvTm5RMEV6UEtOU1BwdUhJanp5L3cvQ2l5eTgxbk12M0NI?=
 =?utf-8?B?RnhJQmZJOUdrQUlkMlh1bDB3VEduWkJFV2tYUXN4amRvZjlMWkRIT29MbE9h?=
 =?utf-8?B?Z0IxdXl2ZzNqTTR6ZmhobnFRaVZLNlRUUlp0M3FJT3hDZmZ6c3NzSm11cldT?=
 =?utf-8?B?ZUpyZDRSS0ViNU1wVUl2Z0xMYzZRaW1YYk41Nkg0em9DYVMwdkMzSEx1VUNa?=
 =?utf-8?B?U2FKbFNJS2ZVeDM4ZE51Q2xSUnJmVmRLaU81dWdlejNZdnpsN0pBc3FxeW5G?=
 =?utf-8?B?bGFaYmJQR2YxYXZKRndyem05ZGdONDQ0NVdHcmxRVUwyampwTGZoZ05tRFNK?=
 =?utf-8?B?b0FEZ2lsZWNXRjk1R1ZGeXo3alBzdUNKQko5ejNWMFhBL0pjbStFRU92T09Z?=
 =?utf-8?B?T1lnSFMrVVVJZHRiLzVNd0xLTXl3WlJ3RFZxdXMzdlFkeDRua21KeldCQ3lW?=
 =?utf-8?B?aFRWazNnam91VDcrKytXbW1YaTl0VVY1U2NGTDVzaXROYkQvLzlKeVJjcUVN?=
 =?utf-8?B?YVBXVlcwRHNRODBtUm5qbkU3OGV4MjVMdm94RTlQY0N0bUJ1cFlPSDJrT0Fl?=
 =?utf-8?B?dmlxL2oxRTNleWM4b0VQamdlcy82NzlFQ2tmajlKQWxXUHViOE5kMkphdEJI?=
 =?utf-8?B?dFJ4SDZjU0tOR1kyelFFNTlxckRTc0FHZmNoZFZrQTZnSjllc003MjlHbWZD?=
 =?utf-8?B?VEk2cHhOTDdocW9oazhiblJYU1NkZDBLcUlrZkNzUzVYN3BUczRwMjg5OUpv?=
 =?utf-8?B?ekdkb2pYUDZQQlA5ajJVdzJPdTI4TFhYZlZuWUZ5aFRqMmt5dndqWDVQZnps?=
 =?utf-8?B?R3YzUzVRVFpodkc3NWVaa1JNbFdnSVhQLzJ1VVhxQnN1VFVXYmlIVEJzdGk3?=
 =?utf-8?B?OEtPOE5VdSt4THlaRGNEZy9Gc3RZMTJKVXRMY2FsZERBRlkramgybTRkQ2lK?=
 =?utf-8?B?NzhkNUdhSlpmaEcxdERqb0RuN1FXeHJRTStvNTFVMXlTV24waXhPQ0FhTVJ6?=
 =?utf-8?B?U09uSno5ZEZZZmZoNEhiOFpmVllVei8xSVFucDlVQmtwQ0Q5d3o5djBSdTdW?=
 =?utf-8?B?YU9qcHh5TTNTcTdnUVlLeU9pMlJ5MVRYTmJNbjI2UUk4R2JWZHV0Zz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ef487b1-d533-4486-585d-08df512d7886
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 11:06:25.2622
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KSsjA60rh8V3RI8JWcsBfKoDJh/Ozp6NC26TT1n5oVj1cE51Yd7BsxAhv+KTjUhc3ZCSTLX42li19k6BHTd6yA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7838



On 03/12/2026 12:51, shshitrit@nvidia.com wrote:
> 
> 
> -----Original Message-----
> From: netdev-bot+sinfo@kernel.org <netdev-bot+sinfo@kernel.org> 
> Sent: Wednesday, December 2, 2026 5:09 PM
> To: Shahar Shitrit <shshitrit@nvidia.com>
> Cc: netdev@vger.kernel.org; mst@redhat.com; jasowang@redhat.com; pabeni@redhat.com; virtualization@lists.linux.dev; Parav Pandit <parav@nvidia.com>; Yohad Tor <yohadt@nvidia.com>; xuanzhuo@linux.alibaba.com; eperezma@redhat.com; jgg@ziepe.ca; kevin.tian@intel.com; kuba@kernel.org; andrew+netdev@lunn.ch; edumazet@google.com; Dan Jurgens <danielj@nvidia.com>
> Subject: Re: [PATCH net-next v24 00/14] virtio_net: Add ethtool flow rules support
> 
> Hi!
> 
> This is an automated message. This series looks like a fix, but its commit messages seem to be missing some information:
> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
> 
> Please do not repost the series just to address the above. Instead, reply to this email with the missing information, so that reviewers can take it into account.

This series is not a fix but a new feature (tested). No info is missing
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think that is the case please reply and explain.

