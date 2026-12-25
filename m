Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798174498;
	b=fbnT+cOJUK96QtbZjld/Ogigw9244vbiGKuWfzzMOfbkV4euj2Ry7hdzCxnUKylilO9y
	 b6J0rs0dD+Gn2qlgLV9jyZhTb8tYS6QSr9pjJAHa3iyFCtCwmxqwZWPiBT5mEPU6X3FCw
	 laxyy6iHiAtFwDkw6P530nYB4dT38KujQ3pOMiG02nXa+7CFpdaqE4fLOk0Muj9xQeHfr
	 jnOMEe/+kkHt2tH/Nl0XfA9FU1c99+nEGS4UiNJDUj2o8wjVSD6S/ZNvYzmCscbEslTAM
	 9j1SPEPE+Qf7dWa2ENgNNlHukQdxil2E2BpMtUqTPKrPPEMsN0O1fMmYwLfAtRaw7OA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174498;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=1QHGADMencac1xfmCVbdBL6p1ey2xSmMbNL4hnXHugY=;
	b=c0tjoBH7o6p42vVFJoh4og6FR77Kga1JvdNzL4XzhO4b7lg0ZKj8ddijF2YEJ8hA/FOs
	 LmgRdE9MWm1mc8rm3LtyQE0uSxx7UjqiOwXSSuZNMxJ+kEHBr8XY36rhbx6Cdozh7hMwL
	 CM1uJ6Vm28b5JlBz3nbR0Gfzm+8Fz1GuQ04Eb6EsdeDVkuZbq7Fos/svjXAARmkLF/LN4
	 3V9k83D9T6VWPsbv9ojD9MiRKcsWqoBcyt03w9wZjmnSGrYdnRwzt2/woKB0xG5Y0yk7m
	 8s2hXPVvf+EawXo2r53+0RXywYlD6Cpd5vpV6z4C0LlPglopoxFy5W70u4qtVIlj+SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oiJ3NTTP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.59
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010059.outbound.protection.outlook.com [40.93.198.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8DC0606A31F
	for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 04:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8DC0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oiJ3NTTP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p+ehCszX5td5KlH5OPzs0kjiUu+e5wsfLrsIu9oDnCvtRAzjoCCnms/E1mDt4MMWDW1A7a2lK9xuC/7MQKw3KKw3M6sOJxC2t/MI3HFU63AAvTuczIunJAweku7567nLynOElkaKx8y/FYnEmFSoco7YuMNZEb9vkyBWZej1vyDkjZgs6uOycLulfZwNSHY0sl6puRVYYl4U0FMKJf//KMDn2pTYcVwU+cHi3ecxqti7sfWdXDGOfdpy0raaJh+coeIeCJjxCpRI+9e206iAKEZQ/7wv8wIeulAohVaHEuhxloaJ9TfK6gb3YBGDCaIhCKShLf8eIX7Z9lXQMu//SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1QHGADMencac1xfmCVbdBL6p1ey2xSmMbNL4hnXHugY=;
 b=l9vga1CUbQZBrELLsLE0sa+2peW9Mv0ntGNQxCdvIeUEM2h0JUXs0WhSsPug0wGupurtyqaT58Ou665VI/AVWekoJHR3NzR0yRZLRPeXl7besCjGJT3Txo17IQfdeL/rZqEQPlVydRyc7N4x+bYKHEiGyRFShWgK2tuuwMqDLFl9OGFA4fBPZhGD4UQN7iJD3kMnl7YyTPxrUpaGeGmqNrxmmY4izmWmi0CDcp3k1TcTR9d3Y9rcGRo/JU3xI7BZuQYj02J3LOg9fgIYlfjGHxIdZ6C6b3DysKANWYsVPHnBqyQXD4M3p/MhUl4zoTBWhMOB9jV4epslJeGhrINPnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1QHGADMencac1xfmCVbdBL6p1ey2xSmMbNL4hnXHugY=;
 b=oiJ3NTTP4268skzyeMWFjcWWLOGGuXk6X7rg4yplsMJoN3usKNXEfipEjUOMfwOSF/cQBxwycKYdpFK9pl1Gh+87kRfOn6O2K4oFZjqpSjojZonWr+sjzYDRcCXRdReK8IvRVuGKp2SxZxgyfiDq11F2InmUx+n3gv7YxB62jmq0kAusANsgtfaLLB+2x0xVXT6x3/PUdFtSTl2h/gcMuw81wUYYeLvOPfqOpBjtQF564+v9GEaNNb/yqvIecjZsh4xGpibaLlCyzieRQA0VLl2u2MnA1SdNXcTt7eFkn/aLsLJeEMxyLyLnWTbikg/YoRe/AuuOXAsBV14FW5b10g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5705.namprd12.prod.outlook.com (2603:10b6:208:384::5)
 by SA1PR12MB6727.namprd12.prod.outlook.com (2603:10b6:806:256::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 04:54:52 +0000
Received: from BL1PR12MB5705.namprd12.prod.outlook.com
 ([fe80::9f7b:f445:12f2:f2b4]) by BL1PR12MB5705.namprd12.prod.outlook.com
 ([fe80::9f7b:f445:12f2:f2b4%7]) with mapi id 15.21.0731.005; Fri, 25 Dec 2026
 04:54:52 +0000
Date: Thu, 24 Dec 2026 23:54:51 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Alessio Maroni <alessiomaroni0@gmail.com>
Cc: yury.norov@gmail.com, akpm@linux-foundation.org, david@kernel.org,
	mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
	linux@rasmusvillemoes.dk, xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org, virtualization@lists.linux.dev
Subject: Re: [PATCH v5 1/2] bitmap: add bitmap_empty_from() and
 bitmap_full_from()
Message-ID: <ay33G21ykiyqlToy@yury>
References: <20261216184008.10246-1-alessiomaroni0@gmail.com>
 <20261216184008.10246-2-alessiomaroni0@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216184008.10246-2-alessiomaroni0@gmail.com>
X-ClientProxiedBy: BN9P220CA0016.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:408:13e::21) To BL1PR12MB5705.namprd12.prod.outlook.com
 (2603:10b6:208:384::5)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5705:EE_|SA1PR12MB6727:EE_
X-MS-Office365-Filtering-Correlation-Id: 238b21da-4bcc-49bf-b8e3-08df62433633
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|261223233116899003|366016|23010399003|1800799024|4143699003|56012099006|11063799006|22082099003|18002099003|261021121427099003|261022105027099003|261102123227099003|261028144727099003|261009223027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dHIgGCF24QET7W7DRgENMECXLBes21HKnzMUduXY+RmHs/H+7kiW+WxP3rYc4Oz8GtqWEJaXxhKPVDMWpeAXXQKZc2XFvh48L4OcpMJB4hHIYW+YMDifT73sQNMVbCPB71i9HtTlT+RyTvUdsjRANmfkGGYj2btIhY0+SUn9OW0aPhx3Kqnd4tp6Xtn+O/2S+70lBWq49TXscC1Et65o/nJSZypfgvvzOYr466yY4EF3FQ6TqcK/e1WmS9mrTmUlwQGjxI141gGkf6mOQooT/FLJXyOS/kEqQQ09KP6ki+3sjPQTUxgKzM24E3F/srEPvIF9pzkar8jxNW6k+uMV0WFwPnJK38R2R51O8AaUdh6dpPhi2MRxRtKfj/J+FLTacXRLvdhDsB3ksbClKWWAtIJgVLVtJT7oA/iDGaCIFy5R3mmSOmOnewP7qANG6q2G2IwXnlmWxDlKE7Ns2tV9r7CwyAxR6z6RQHfaCzTNekUXVDjjWYuS4wplP9ngAD7KC5PvCSc3tQxcNCa7nnD7COzb6nMIiQ2g6XoMnk4d599CZ2YIU2yewk0Q+QDp4OOzjHaU5sNx0eBwh/jgFpCUz443NNlLP1K8UU8NlrfZ8PjbSMc8NO4sg5txw9o2lCNHVK1aix7Zw+TRc8Qvg1iS4MdfXnvgla3E1kmaUdXa7eQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5705.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(261223233116899003)(366016)(23010399003)(1800799024)(4143699003)(56012099006)(11063799006)(22082099003)(18002099003)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(261009223027099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wJbNGThnXECb5uaSrsVh+qm8ES9sTxRimyEFSYdKiGjvFlK5fCfkwc3DkPld?=
 =?us-ascii?Q?BgAt9GHEbFSX/WAA9bTqFfXCLELuta9zIo+ItoeweJzxWqeJ8HOQqhbaunXn?=
 =?us-ascii?Q?BRCOfeYlLh7lF9p5I1HwTgcedMYfUMcEioD9mxeyMg/m3glxdAEjQodwXZFd?=
 =?us-ascii?Q?B1uYWuGKHZuCg74FzQymocrr3zEdUvWnen7+9psjLd1mMAz6HNKMqLgBEd1N?=
 =?us-ascii?Q?UQthBHhT0OIWbYPMXPxiqKFr5BL7RvtyBNi2Y9yL8PmrfsTPBIBJ+tHyQR1w?=
 =?us-ascii?Q?pjQKBl14TO/652a437ydwbPDRePWwhnwgJbwQiqEuaBp788ITXH0wLlB2siG?=
 =?us-ascii?Q?k7rMmJbEsWF55M68e+lPrtT1M2pw+mS7AdJ/blkR2xqyS+sMHXvpCc71ToEu?=
 =?us-ascii?Q?LjH/1CQDd416/yxbJ51zWHfF1u1oqiYX5s49I4C7E/8pwhf04CIOkDYCkceK?=
 =?us-ascii?Q?bj5VFps5J8LUFPuLLIfbapkir8F7tWSOHUumpRUZ4gvKjPZVCw2FMTB0vZJX?=
 =?us-ascii?Q?henw7jeYg/P2vnkPPi4Iixp5aM3kHp3ceI6fVCRJx+SoXfmgrW9iicRhGkpK?=
 =?us-ascii?Q?z66pa813tlL3De7M57LD4QUmLVdc5DiMlo/LtwjaGxt+H9vnPpOVKyELhsd6?=
 =?us-ascii?Q?WebUd/6OOvUW2YL8rUyrYwsusYmCBxBGyT/8ci+1V1dkigKE1qv0xSs1dYKu?=
 =?us-ascii?Q?iSzUd1XvpYmGV9FmLxPBjIs0MCRI+/7tD3hVvMzrj4KTIrCVHhlHqg3JZ26r?=
 =?us-ascii?Q?DH6J9/4yh11B4rgnAfV2hPL1/Muv66W7ZGUtAYz+Vqa98OGowDRESKITdYUY?=
 =?us-ascii?Q?Yjh8oUshoC94ZJT7PoEeXeQ+C5DtAjq/7yki1RJWiKhtuxR9u14IOnVFPuvd?=
 =?us-ascii?Q?mX9VuCtEddSizuiB8whQXMvDq/pA7uNu028nmYhSBRrH7XicOmBNb6/MpX9X?=
 =?us-ascii?Q?AP+3STzTOxkAQEngPciXfEv5X/CJeBYEWhvvNKshW72SaRbp+7ImOtN72iUp?=
 =?us-ascii?Q?ke7o30Zi75u+wGTtfbgPgnySoTif6i7i3wMQjEGVQ/GzdTOtceYa4l37FOVF?=
 =?us-ascii?Q?rPiXlbSQxz9iDEC5LXpuLA1o5pEPHKYMj/rVAsv9nWTUwGoXkA139EQyFZto?=
 =?us-ascii?Q?jZMavYB7+E8OGh7FN3bPWYKvtoOud180UhVHFjhYDGfwbBF2Ef7klhEdFAEn?=
 =?us-ascii?Q?NwJNLBfEAcwDchjjmJtmPGsyYedfktFKpoV3PpLFHDEFZiGzdGOnhY5SK0TS?=
 =?us-ascii?Q?dbeNTv35UPHvVkxrcEXYUgYolpE5JHrbvHkVUoeCsTAmNvEIyaehbi8bgvJy?=
 =?us-ascii?Q?uWJnyce0aFcB4cX207ILEJk7BhF3vaunPWhNe2xRjyK2oFInXg+bQXAOb3tk?=
 =?us-ascii?Q?q4emm+7ALqZ/fP9j3LRDIy6j5LjAWVHIIiT0oZ0Ph+knU95UzmJ0dvrYVQyv?=
 =?us-ascii?Q?1Cb9Nuqh5VhAZmXL8SMDFK+buiOcKkexS0f/02+RYW8H/FyxQ4Pxv+AS3yiL?=
 =?us-ascii?Q?s49RS16GNPGEaJtPRqw8HTX0uZObLoiT3vkCjDTuWAtiFAipdUUrbGvKTs3Q?=
 =?us-ascii?Q?8pEXxzpmHg5Q1q6CpcG9Cr6Orn8dvP7xioThjSVRLOJtsq+kdj4QnC/b1jN4?=
 =?us-ascii?Q?NmHi3hvHZvmc8ANZMu3hbYoHXpvQXwq0h7oD848P7qdVcxKJvhJzWqQwhSrZ?=
 =?us-ascii?Q?9rdI3fcwThrj5PSS8ucyv2j9aaPJikpIRBE+VYqPIdYsgIzRkC7IMabgZIne?=
 =?us-ascii?Q?/jT1NKRNRg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 238b21da-4bcc-49bf-b8e3-08df62433633
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5705.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 04:54:52.3695
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sd8G7hHrEx2iL7aCd3WVQ04wkG4vTGeAzDby8cKnD+Nl0UIlasrREyloiy63ES0vmzFNpF78vx+IXQa/iOkadA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6727

On Wed, Dec 16, 2026 at 07:40:07PM +0100, Alessio Maroni wrote:
> Add bitmap_empty_from() and bitmap_full_from() to check whether all
> bits in a specified bitmap region are respectively clear or set.
> 
> Both helpers operate on the half-open interval [start, end), allowing
> callers to check a subregion without manually adjusting the bitmap
> pointer or implementing their own bit-search logic.
> 
> Use small_const_nbits() to select the constant-size fast path, with
> GENMASK() to restrict the operation to the requested region. For
> other cases, use find_next_bit() and find_next_zero_bit() to detect
> whether a bit violates the expected state.
> 
> Treat empty regions as satisfying both conditions, preserving the
> conventional bitmap semantics.
> 
> Extend test_bitmap_empty_full_from() to cover bitmap regions spanning
> 300 bits, including ranges beyond the first unsigned long and
> non-word-aligned boundaries.
> 
> Exercise every non-empty interval in the bitmap and calculate the
> expected results independently using test_bit(), avoiding an oracle
> that relies on the helpers being tested.

Please ask your AI to not explain every line of code in the commit
message. Sentences like 

        Extend test_bitmap_empty_full_from() to ... 300 bits

are simply wrong because you're adding the new test, not modifying
the existing one.

Can you please try writing the commit message yourself?

> Suggested-by: Yury Norov <yury.norov@gmail.com>
> Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>
> ---
>  include/linux/bitmap.h | 47 ++++++++++++++++++++
>  lib/test_bitmap.c      | 97 ++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 144 insertions(+)
> 
> diff --git a/include/linux/bitmap.h b/include/linux/bitmap.h
> index 08de1467367e..6e146b2a01eb 100644
> --- a/include/linux/bitmap.h
> +++ b/include/linux/bitmap.h
> @@ -62,6 +62,8 @@ struct device;
>   *  bitmap_weight_from(src, start, end)         Hamming Weight starting from @start
>   *  bitmap_set(dst, pos, nbits)                 Set specified bit area
>   *  bitmap_clear(dst, pos, nbits)               Clear specified bit area
> + *  bitmap_empty_from(map, start, end)          Check if all bits in [start, end) are clear
> + *  bitmap_full_from(map, start, end)           Check if all bits in [start, end) are set
>   *  bitmap_find_next_zero_area(buf, len, pos, n, mask)  Find bit free area
>   *  bitmap_find_next_zero_area_off(buf, len, pos, n, mask, mask_off)  as above
>   *  bitmap_shift_right(dst, src, n, nbits)      *dst = *src >> n
> @@ -576,6 +578,51 @@ void bitmap_clear(unsigned long *map, unsigned int start, unsigned int nbits)
>  		__bitmap_clear(map, start, nbits);
>  }
>  
> +/**
> + * bitmap_empty_from - check if all bits in a region are clear
> + * @map: address to the bitmap memory region
> + * @start: bit offset of the region (inclusive)
> + * @end: end bit offset of the region (exclusive)
> + *
> + * Return: true if all bits in [@start, @end) are clear, false otherwise.
> + */
> +static __always_inline
> +bool bitmap_empty_from(const unsigned long *map, unsigned int start,
> +		       unsigned int end)
> +{
> +	if (small_const_nbits(end)) {
> +		if (unlikely(start >= end))
> +			return true;
> +
> +		return !(*map & GENMASK(end - 1, start));
> +	}

If start >= end, it's a caller error. We don't optimize for this
case. Your unlikely() return path is consistent with what the
outline version returns, but that's more a coincidence. Please
route 'start >= end' case to the outline handler with this: 

	if (small_const_nbits(end) && start < end)
		return !(*map & GENMASK(end - 1, start));

	return find_next_bit(map, end, start) >= end;

> +
> +	return find_next_bit(map, end, start) >= end;
> +}

Thanks,
Yury
