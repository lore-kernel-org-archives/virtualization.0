Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796136988;
	b=DckjDvMH/WaXi+rak9XQ/bFGKGWkOZb5iYFADfkGL8tYxcWkMk4t9SVvEfcWRW5RWDYV
	 dTYLZ5yy7oxRnA89dy1qsnI34Wq0wHMZQBu79unwi/AJ+A07MvM9OfPso2j+FGz4ncdPA
	 mfdFhFQUEgto4ibEpukwkVzpigDDW8RNR4hCbB8Y6OuUmvIOciz8r9dDbi021twNm9O68
	 PiJzugkF4BhqUywKrQv1DwzOnoEYCQc98dhOXqqywzgSn7GBu/EeiSm/Tc81QQgKPVJ3h
	 9cF00kScWq6ytRg6e8swxKSXjWpkBvLY71ciqBKrECOdLteDckWAmFzss7FTCrdYHAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136988;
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
	bh=/ilIZTZkyjMXNZlVH7mE4VlV1vROZQ9bs0cJJ2kFIZA=;
	b=tXuPbcA3SE6CcXjf0bDXTZ4Hl52AXBP6NvgsRJORRLIb1dZdG1WSYJoClqVvqYln+Xqz
	 BfMS7hkuxLJUnpjZPnxpEqQxawets3eLQfUZvRAyoHbgdzx8LQ5HfK7bXM+zM/ruoBZWp
	 9F6w+ViAcH0+Af2JnYXm5FwLlbajivFlfGG1OBI6n511XxgcFrEgsFaoffoPL7nUpMx1K
	 gWyI+SUASEpc8XENPI9rehXiSLigRn8oQ7hzI59zWXXwdwnLhxYHArpfRuRS9ij+RSqqF
	 9hIeo4h5wnCR6CtNvE2m/riUIqmbGyF/Pdxjh6/yKGeFKbCfEAW4MvfvtHEXGNCQy+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oixeM40U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.0
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010000.outbound.protection.outlook.com [52.101.193.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633CA606A320
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 14:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 633CA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oixeM40U
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PFYYM4wH74i4pYILF1jnPKLY0UqJpFxk5XBwR/Zku1djEPjVMoNeC+Ga1/8hdwOAfHXgO2CAKFmughXRquhqia1OhBpwNISyGWAYBtOWtoGZFmjx78nWYi4wglHxId5U/bC7qYnXpBmnNqFMy/Lp1hHNLFDASsZvelC9a6RxgtIO/DmIzv7j9Mtc6dSnaKdJsSdGOQpgGRT1AsxXnevJWgASXxZfPp8iYJkcCtNjUA0lONw6JYS5Ls+Z+AwPwVHm/k3wYvbVONATxLKT7E+xIKKCoaVVx9N8fhYu9RyK4XfEpFj7WMrkOKBkN7P//r2s9H97JuFf8oa/66E2xykrug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/ilIZTZkyjMXNZlVH7mE4VlV1vROZQ9bs0cJJ2kFIZA=;
 b=ifQQtv2vxquFj8lbLq/I6zuv9noztgoS6qw4yNSDzDpOO0gcDaFVWbo9Zu2zJPW5qc6cbLxCzSPV02S7Rl7sb+xfpKxg4b+z2askgAcrJ1Pkxw/gEUWjKK2cAaMqGkA1uIFd6MoJO2e+BqvYUrtu0n4rbrx9Vuq9b198ydY5y0NXBjVlZKMKlW9jr457yhJK3q3WXW0XvpTai1VYLlsZHTguSh36xojaAObyhMP0Pp/d5AL7ZbOd7ZJGlDQ8sUEo2Yj9aIBzBy1kB4regVPDWKIEevQSo50QUGZVP64yKPPvTQlm+Uyl/g+XYVhlU9IIsJV2YE2wQEmWUv9wO2D67g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/ilIZTZkyjMXNZlVH7mE4VlV1vROZQ9bs0cJJ2kFIZA=;
 b=oixeM40U7xyBGhRgZTi9+FiSWoedtg8+ZMV6LDN0J47AZXeOF1cg/BcuVCkjRyli2M6iFfmr6L0ETx/3oksnomJLhFg/s7tKFfKerP+jFKutWnRMpeF5v03x3+pOw8CpkwAOHpBZBbmhpSFRhajoY1MCfFnkGpOpPopwetUEsTomVtv2bHSB4Yv8cRPj/eVS+M1gTiqxtdB7weZn1Bjx5Zr0fzTaU19fLFpVTQd3Kga0wvWZWi7geEd1pE1WNTx2oWsjNKz6Ax/6XU5mEPUmvc3Tm/mHRVxFoJq2TBtYWr5W+OzrD0hZE8RKk27xaMG2ssv3EiBxmIDkN7oYhtE+hg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by PH7PR12MB5879.namprd12.prod.outlook.com (2603:10b6:510:1d7::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 14:56:19 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 14:56:19 +0000
Message-ID: <5264a382-eecc-45b5-bf51-1cd5b2f3275e@nvidia.com>
Date: Tue, 1 Dec 2026 16:56:13 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [net-next,v23,10/14] virtio_net: Use existing classifier if
 possible
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, mst@redhat.com, jasowang@redhat.com,
 pabeni@redhat.com, virtualization@lists.linux.dev, parav@nvidia.com,
 yohadt@nvidia.com, xuanzhuo@linux.alibaba.com, eperezma@redhat.com,
 jgg@ziepe.ca, kevin.tian@intel.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 edumazet@google.com, danielj@nvidia.com
References: <20260831161109.2999926-11-shshitrit@nvidia.com>
 <178835474741.3394541.2162581150485655984@kernel.org>
Content-Language: en-US
From: Shahar Shitrit <shshitrit@nvidia.com>
In-Reply-To: <178835474741.3394541.2162581150485655984@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL0P290CA0008.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::19) To BL0PR12MB5505.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL0PR12MB5505:EE_|PH7PR12MB5879:EE_
X-MS-Office365-Filtering-Correlation-Id: f0f497ed-beda-4130-62c8-08df4fbb4194
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|7416014|376014|23010399003|10067099003|5023799004|11063799006|56012099006|261022105027099003|261021121427099003|261022075727099003|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	V6cqmGPmWs3M5BjsUB0aBrwpKs0JRaG9Bycrhog8GAyImragaC33fJgRymd6IvoDVDpOB8FfQeMXL1Cvx/F7MQFWdoVEk7m0FmM1/hhAbmtF8myBz4f7CQCR2NOzajMkMP3RMFs9MNjp4ofl/Z7PNIN3PeLnChoqUrZJUKowEmejvdqr1BqPwaKzD5cFZZS/rHAVHUxpPShLFZEQamX64QaoFl6ZFgBL/wpf/5R+ot3lsEhrYTrT8Rv7Bn/4l11gpz3hBYlycgonPWp1jbJbEkEC7f1AKKsILaWC1ZV5UP3vp40KV1ktOfmnJZuI+AxehaiJUeUDuBCkZKmLW2bNSx2Vbuh2Sj6UnIl9mERtJPoGbLfzXHbIa8t1bBmJlfsFU1KYnoeGOCfq+FwvqnW37+jyCZ1QeMNz0xYTLXulAPCfFmgDtW8kGFjohGkxfYME5OCtjHeCw09rPD0IYGjfYgLCkr7KbRsHhkaHJbgInwXdesAfRcIgZZeuaz5P5A0fttsd3B+VhViWOHOQDFE/Q8XtWQ+rJ3//Mx8a/hcRyhEJUJw658BD6p5bhVgOXzWdU50sCi36KM0WSKiVuYNHByWC/lgFppA6tDrtsx+/MSCuBI/95aONsgtLXK6kJ/lpBMQtJNWwWfxG9mvskw9xgFLfgpdfDcs5jLPQqZSywQM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(10067099003)(5023799004)(11063799006)(56012099006)(261022105027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YVB0NU04U2IwMkxkQU1tREt4TFNZRHJFWmxtNTIrSUhpK3VQVjh5aUNmVkR2?=
 =?utf-8?B?ZjEwcG9MVVRDdHA2WlYrKzFIcXhkL1M3RmdidlQyUTlzcFFWOTlCdThVemFK?=
 =?utf-8?B?SytQYUUwL3FTZ25MejdsblZHVW1Kd0xIQ0thcjhoNXZLa0t5c1pJby9acFRN?=
 =?utf-8?B?VHZEcjgrRjk2NWJaZUIwMGpTa2srdUJxc2lXbmZrL2F3WVVXSm52YUd5czQx?=
 =?utf-8?B?NWlCNys5ODVGSUhUdmcxVTNzT3dILzkrcHpDUW1md054eENiN3BuRm9Qc0pv?=
 =?utf-8?B?ZitqaGZ6UUM3T1UvbExzQmh2K1JacXZlWU5zNDljMGk0Ni90UEcvNkJ0ampa?=
 =?utf-8?B?NDZ0SWdoUTgxVnRPSzlJK0VnclIzWW0yRWJwT0cxSUZPODZOUk14cDV3UTZq?=
 =?utf-8?B?R0VmSjIwbk5qcW9ncWlqUFY5MzJ0NG1ITUJSWDAyZ1R0VWFLSUg4QlJUeWxU?=
 =?utf-8?B?aGNjS2t4amhoVk1kVjUzWUF3cWNxT1lsUW02dUY4NS9WNEZxVnpjcUVjMkg0?=
 =?utf-8?B?L08wc01wOHg3ZU9hSlJJczU3c3JUL0tFNkJPZ2JPNmNveEd2SDA5cmx2d1Ax?=
 =?utf-8?B?VDBsamhJSTlTNk5iaGlkTlNZRVFvOHRUam9zNUo0aFJDZ1IyTjZBSkN2UDFt?=
 =?utf-8?B?NmF6SGZ5Q1Z3ZWkwWWVFUW83RFpyRUUzaklTQkl5dFVYMGRScjNGMjNrMHE3?=
 =?utf-8?B?YTNCK2xmMDJia0NHMUZIK0daWU1remVRR0JpYXBkWUpKKzRINkJEQnFuZFNj?=
 =?utf-8?B?YlNuU2J3dm1jcG9DTEN1RVlQeDJXRFE5NDhRQXlsZGFDaU1pSUpGVGhLWTF3?=
 =?utf-8?B?VDJwYWl6WnE5aXdoOFNYb1NxV0xEblZtM0dYQmNyQkxBVU1CQUltTGc4VmJj?=
 =?utf-8?B?SXN1aG9EYlFQejl1OEZFam8yWTFVczllVC92SGU4d2UwUCtQU0tKV2JRSGNo?=
 =?utf-8?B?dTlGM0YxSHprTTlTaUJaVzcwdm05cjNOZ3FJNDVodTJLdktJaW5qVW8yK2Rz?=
 =?utf-8?B?eDJON3d3NmhRaHRBT2gwTjdXT3hyVU1IT2w3YVFaQU4rbWtVTGNVZzN4Niti?=
 =?utf-8?B?bmcxc0dxN1NvcWwwOVp3ZXcyeHVSS2s1N2d5L2ZjWG13WDMxUmcvREdPUGUx?=
 =?utf-8?B?a0JRNFFrdllxYnoybDE0UEZzS3hqR3VHUk9NMVNSM3dORkpUWXp3L2hJaUhW?=
 =?utf-8?B?NW96cjJyZzVaOFp3d09TMUFqOWNvVk9xWTBHektOQUVmZnZCcnhQYnQ2WlF3?=
 =?utf-8?B?UkRsUFVXSVVEMGEwTkJPNDZYSlFFOWl2Qk96Y1RyR3V5ckpLRzFSa2VyVy9i?=
 =?utf-8?B?Uy9uQnZMVVFGemxqdG5FRmM3U1JabDVZUE91eFNzb0VpQnRHVlRUM2VjSGN6?=
 =?utf-8?B?VmRVc2xZSXlCdG5FRG1Jano5TGJZakx5RkxFMjBudEZ2OUw4KzZOcnlVK0RL?=
 =?utf-8?B?RUdmejUxV3JRT2ZFVmQ1dStNK3hTdVV5TStXc2hXdmhnZldIRThwQURLYkxn?=
 =?utf-8?B?R3NEYm56TVlxUGozMFg3V2RIbzR2NnFDZ0NMQjRTV3g2aFppU0ZidzBLMXFy?=
 =?utf-8?B?a2p6amNEeXV2UjRxb29ndkc5eXcvOVMwc01jZEhjRmZOK2FwQnUxR1B2d1hW?=
 =?utf-8?B?alQwQktVRlNlbi9aWkQvbFF4ckFEMCtkdWk5UnpYbE9EWk1OdUd2Tk9QcVpo?=
 =?utf-8?B?RitNTDA1N0FHZlNacndFSlpWWlEzaGxDOGhWaXNBVDNMMEVnbW8xM1liVWY2?=
 =?utf-8?B?amJEUFg3ZzUxQ2lmc0xrTjdYM2RubXNKUGVESzU2ZmdyNU5sSmZmWEdxYVBk?=
 =?utf-8?B?dTVrVW9mYWRDWnV3SFNZd2FFRko1U29Vbll6UUlocmVoVGYrU1R3bmc0MzVr?=
 =?utf-8?B?Tm1MZVRvSEF5WVArM3MvdmU5RWUxM1NpcDBlS3VjREhIUVhnd2VvczViQk9G?=
 =?utf-8?B?UXl2dFdadEZPbUp4T2pyVWx5bFdIcG1DNzdpM0VJZ3VrelBsR1Q1Rzh5UFVa?=
 =?utf-8?B?NzIrUE9VclV1SEQ4QWh5VGhjWkNVMEg2S0R1ZklmNUJ5dkxsZ3RkTDJpWThm?=
 =?utf-8?B?S0h3cno4d2pFZis4Z3BIMzF1Y2QwRUp5aktMR3dGaE5YR1hCM2ZyZ0JoWEl0?=
 =?utf-8?B?RDFHZTh4c1R6Y1BGZW0rS3pwRi9UYkRvb1pFOTQrd3VBbWJhdlhSazZYRS9x?=
 =?utf-8?B?bDRwQmRsQjBJaDl1V2dNYWJSN0JYc0VqbmhpNFcrNEVRNkYrSnk2ZlgvRmdB?=
 =?utf-8?B?QlhHdTJBaUVQU0ZMRDFWUEZOdXNTcDhQTzcxSVRSWUprNkNPREFjMWhEQUFE?=
 =?utf-8?B?SDh3ZE1FRjNwa3VjKy9IMHNwQ0VBck1JWldMK2V4dHlNRkNQUXpjUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f0f497ed-beda-4130-62c8-08df4fbb4194
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:56:19.1058
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 42Ug0lmnRM5I7jATHUBy2Mod4mvsS07yIPZVmTywW6EZdo0nJMjXKUoG1QXoOfLBFJmc9CFGKYhAUPuPuWQryw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5879



On 02/09/2026 16:12, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider:
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> - [Medium] `try_destroy_classifier()`
>   (drivers/net/virtio_net.c:5871-5888) treats a failed…
> 
> --
> 
> virtio_net: Use existing classifier if possible
> 
> This adds a refcount to struct virtnet_classifier and makes
> setup_classifier() scan ff->classifiers for an identical classifier
> object, reusing it instead of creating a duplicate device object.  The
> release side becomes try_destroy_classifier(), which only destroys the
> device object when the last reference goes away.
> 
>> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
>> index 6217c5bcfee9f..6c07eab047afe 100644
>> --- a/drivers/net/virtio_net.c
>> +++ b/drivers/net/virtio_net.c
> 
> [ ... ]
> 
>> @@ -5823,11 +5825,24 @@ static bool validate_mask(const struct virtnet_ff *ff,
>>  	return false;
>>  }
>>  
>> -static int setup_classifier(struct virtnet_ff *ff, struct virtnet_classifier *c)
>> +static int setup_classifier(struct virtnet_ff *ff,
>> +			    struct virtnet_classifier **c)
>>  {
>> +	struct virtnet_classifier *tmp;
>> +	unsigned long i;
>>  	int err;
>>  
>> -	err = xa_alloc(&ff->classifiers, &c->id, c,
>> +	xa_for_each(&ff->classifiers, i, tmp) {
>> +		if ((*c)->size == tmp->size &&
>> +		    !memcmp(&tmp->obj, &(*c)->obj, tmp->size)) {
>> +			refcount_inc(&tmp->refcount);
>> +			kfree(*c);
>> +			*c = tmp;
>> +			goto out;
>> +		}
>> +	}
>> +
>> +	err = xa_alloc(&ff->classifiers, &(*c)->id, *c,
>>  		       XA_LIMIT(0, le32_to_cpu(ff->ff_caps->classifiers_limit) - 1),
>>  		       GFP_KERNEL);
>>  	if (err)
> 
> [ ... ]
> 
>> @@ -5835,30 +5850,31 @@ static int setup_classifier(struct virtnet_ff *ff, struct virtnet_classifier *c)
>>  
>> -static void destroy_classifier(struct virtnet_ff *ff,
>> -			       u32 classifier_id)
>> +static void try_destroy_classifier(struct virtnet_ff *ff, u32 classifier_id)
>>  {
>>  	struct virtnet_classifier *c;
>>  	int err;
>>  
>>  	c = xa_load(&ff->classifiers, classifier_id);
>> -	if (c) {
>> +	if (c && refcount_dec_and_test(&c->refcount)) {
>>  		err = virtio_admin_obj_destroy(ff->vdev,
>>  					       VIRTIO_NET_RESOURCE_OBJ_FF_CLASSIFIER,
>>  					       c->id,
> 
> [Severity: Medium]
> With this patch ff->classifiers becomes the authoritative mirror of the
> classifier objects that exist in the device, since setup_classifier() now
> scans it with memcmp() to decide whether an equivalent device object is
> already present.
> 
> Given that, is the unconditional cleanup in the tail of
> try_destroy_classifier() still correct?

Destroy is best-effort. The driver-side entry is released even if the
command fails, so the device object may stay allocated and a later
create with the same id may fail. WARN_ON_ONCE reports it. The same
applies to destroy_ethtool_rule(): if the rule destroy fails we still
drop the classifier reference. Retaining the entries would need extra
cleanup and reuse handling, so I'd rather keep the existing policy in
this patch.

> 
> drivers/net/virtio_net.c:try_destroy_classifier() {
> 	c = xa_load(&ff->classifiers, classifier_id);
> 	if (c && refcount_dec_and_test(&c->refcount)) {
> 		err = virtio_admin_obj_destroy(ff->vdev,
> 					       VIRTIO_NET_RESOURCE_OBJ_FF_CLASSIFIER,
> 					       c->id,
> 					       VIRTIO_ADMIN_GROUP_TYPE_SELF,
> 					       0);
> 		WARN_ON_ONCE(err);
> 
> 		xa_erase(&ff->classifiers, c->id);
> 		kfree(c);
> 	}
> }
> 
> virtio_admin_obj_destroy() is synchronous and returns non-zero when the
> object was not removed, and it can fail without any device malfunction:
> 
> drivers/virtio/virtio_admin_commands.c:virtio_admin_obj_destroy() {
> 	if (!vdev->config->admin_cmd_exec)
> 		return -EOPNOTSUPP;
> 
> 	data = kzalloc_obj(*data);
> 	if (!data)
> 		return -ENOMEM;
> 	...
> 	err = vdev->config->admin_cmd_exec(vdev, &cmd);
> 
> After such a failure the device still holds the classifier object while the
> driver has erased and freed its tracking entry.  Does this leak one of the
> device's ff_caps->classifiers_limit slots permanently?
> 
> Two follow-on effects also look reachable from that state:
> 
> - the id is immediately available to xa_alloc() again, so a later
>   virtio_admin_obj_create() for that id can be rejected by the device and
>   userspace sees an ETHTOOL_SRXCLSRLINS failure the driver cannot explain.
> 
> - an identical classifier requested afterwards no longer matches anything in
>   the xarray, so a second device object is created for it, which is the
>   duplicate-classifier case the commit message says this change avoids.
> 
> Would it be better to leave the entry in ff->classifiers (and restore the
> refcount) when virtio_admin_obj_destroy() reports an error?
> 
> Separately, in destroy_ethtool_rule() the FF_RULE destroy result is saved but
> not acted on before the classifier reference is dropped:
> 
> drivers/net/virtio_net.c:destroy_ethtool_rule() {
> 	err = virtio_admin_obj_destroy(ff->vdev,
> 				       VIRTIO_NET_RESOURCE_OBJ_FF_RULE,
> 				       eth_rule->flow_spec.location,
> 				       VIRTIO_ADMIN_GROUP_TYPE_SELF,
> 				       0);
> 
> 	xa_erase(&ff->ethtool.rules, eth_rule->flow_spec.location);
> 	try_destroy_classifier(ff, eth_rule->classifier_id);
> 	kfree(eth_rule);
> 
> 	return err;
> }
> 
> If the rule destroy fails, can the now shared classifier be destroyed on the
> device while a device-side rule still references its id?
> 
>>  @@ -5885,7 +5901,7 @@ static int destroy_ethtool_rule(struct virtnet_ff *ff,
>>  				       0);
>>  
>>  	xa_erase(&ff->ethtool.rules, eth_rule->flow_spec.location);
>> -	destroy_classifier(ff, eth_rule->classifier_id);
>> +	try_destroy_classifier(ff, eth_rule->classifier_id);
>>  	kfree(eth_rule);
>>  
>>  	return err;
> 
> [ ... ]
> 

