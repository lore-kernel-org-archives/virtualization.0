Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796662542;
	b=DnYa9qRIJQLPe9CbGBtIgO7h6xcVkHJhwBLB4B0cixUyJKTjSpWcW0zezs93KI4FptOT
	 vxjl7ZIkpLPuoq7TBJ73XOQ3okiKjpBmCCTYepmVpbjLCH8fxeFhLVda6CruYTZ2ZwlBg
	 d31wnsACXx4Yk4vVNlTooHMseuqK+XBeRh/vpLTx8naxRqy6B14P2NqTQ4toRs/R/LBBC
	 UKETh571LNScIwugGCzQFr6lDSMdDvl5GTKST0n5DjM48k+Buit0pItIJ4x6EVJseG07f
	 hCaTw03OJ7XPAOxG4nzSvwit7nt0S5poTSLEX+hTvwsv44NRZBT+nFKn4Ghk0/pCEZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662542;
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
	bh=00+mEPjFRw0xYEPWYLiUEdtfMh6vpwACsxX55qtZ6NU=;
	b=AaHNqPTAMine7+iCaDQk0zNVi1k3LumqYhsYdoLnf+fjE+udF1NjFHliIYxcCBuG2E87
	 SuZ2HHBJwOxpYjqaB3+b4AaJv8dm5Ji9n1y0ar53VT1M6wGz4EIub+HF3He4YXJXO/rgD
	 FPbjkLXh1gBMcx4Fbd4Pz45rKjnLvyua0e+JJQEP9VH8NmW8IJAk2kszBkTtvxeLbzYkC
	 jaatvhjBQiwclqX+pttzTJR3mHHkvC/Ds7CEVY6bxA3NCmX8KGWmNYTNS4pc8yEGYGZy+
	 IkoSBNdqXGtKH1YzXM+549SeADEUCmJPU1W6Ay6PbqIZ/aFzDqPEzm7odK3eaxa27Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=udE4oRmB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.51
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012051.outbound.protection.outlook.com [40.93.195.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5794B606A324
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 16:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5794B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=udE4oRmB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ykCZL1DyFeTOERj7fj7t3CGkbeEeu/NW/GE2w9iiPfScijgoHFF7n4NcWIrUPVUw9wcbZe4dNTe8yZ1oBd4a4nI0xAzWWx9dixwnRyf0VK3ZFQfMwaw1IUKVnf9Yg030t6iFnZYmWlGmG8AEWiXbnQt+sSn+yhJMbaXRUaR5eS3kV+SWwkWf3vyAjOEwVO3e/9FHYwomumqd8s8tPMtY3h6CT8kYJioQ41ZV9ea0sfc9JgyCwHHmWXXGxPGccRblbCcLvcielujRvCxKfh0IOAW9SEMldND2eswIxYrS5MDh9ZFAl5RY9E7Rq6eiKjziB3IGuor43JnAqgaO4uHgzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=00+mEPjFRw0xYEPWYLiUEdtfMh6vpwACsxX55qtZ6NU=;
 b=vFbzMXGqwyKugmhsMSJn8VS8Azqn2KPsTgEZADfXUvH0WXybDj+/0tXUvZh27cwENHAZgf6ZPlGuHMJMrJd5gPvCd0ZhufbvbA3yTDXi33WFpbKcLBir8oQnGrUOKXucafE/g+LQLSiX2So1/f8fTI2b+mUk7m0yiETZ+YLYqmRlV/BEZjh5ii12jK5f/a1zgBygi8uxBe4UQsBUm88t2dzekCSUPNeYyZa4FqnuPB7eyiYmYTe6yfmtLD45WPHJQGWsRmN7qcXASyAVtxH0mMuET84UXDpYxIMKjUVqVTN0UHybkTxU6U19agZt0vDueqwxul/1N2Z/JuBgLgWOxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=00+mEPjFRw0xYEPWYLiUEdtfMh6vpwACsxX55qtZ6NU=;
 b=udE4oRmBzTGtBE78YDATGlVNYPW5cXzfw4QiHJYLnhZ7MhC1eGr9p55J0kKJYc5cv93iLSQl0piUi1sv0irjE1tbzfGgZRB0dBIImtZK/efLqwyrB//InCHqbnA62UOc40PFN6M5MzC0xPUB+VPGlB23JjrOcthrTTbDl626IPLReOuUG2/Ck0pjq5nLjjOFkOBpS7q/jFh2fWkcMM5SBdtwfMlfoP3NDSNzQN0MIO3D5pGxNYuJ8/Xq4+KEM4jjFOIRAVHVPss4UI34mOuF6WwXeBfWE1Bi7bDV0p9qxJvYPVlTilNL+sFFt3JFb+qthA/yWDwIHZUKCBdoyTZz1w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by BY5PR12MB4084.namprd12.prod.outlook.com (2603:10b6:a03:205::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 16:55:35 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:55:34 +0000
Date: Mon, 7 Dec 2026 11:55:33 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Alessio Maroni <alessiomaroni0@gmail.com>
Cc: yury.norov@gmail.com, akpm@linux-foundation.org, david@kernel.org,
	mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
	linux@rasmusvillemoes.dk, xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org, virtualization@lists.linux.dev
Subject: Re: [PATCH v2 1/2] bitmap: add bitmap_all_set() and
 bitmap_all_clear()
Message-ID: <axblBUvqik_prTR0@yury>
References: <20261206163641.430682-1-alessiomaroni0@gmail.com>
 <20261206163641.430682-2-alessiomaroni0@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206163641.430682-2-alessiomaroni0@gmail.com>
X-ClientProxiedBy: BL1PR13CA0016.namprd13.prod.outlook.com
 (2603:10b6:208:256::21) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|BY5PR12MB4084:EE_
X-MS-Office365-Filtering-Correlation-Id: 2e5b1796-ae33-4bd3-f1db-08df5482e93c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|10070799003|4143699003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	Rn7JznGy/KUhaKBBcwykXIcF4ddpvB1+VKL2/T/RAosodFZiDWBvpcYJUFZqNWwE1pGXA8lr2Nfnnd3E9JmsM6hwemGK7dV0wg/83XyB79W/PbRghFdwcZxlriyGjHJAA0dNuKQ8IWMpOjI+FA2/8O4zDCdRouCXDrHhpOsDWBPKnYWJX89qkhMA607uUqVPt5GqnmH8pULSJkL6662309kiGMBuThEekyz9l+OzL/T7NUXhqrYvcOQNyS7mF45GrdccBojh78d222l6aVluvt+vJvWbLZBB14wYqaPll2ODunlt5zGKSxVAb7etOlOT2GTrXTcBeV/NnZ7L1d0I4ML6CSstqzWAYKMn7N0YwtcbM1Vt6GWyfQce5/dpOHEptQtA/4lSh+P6HmFeqTCXjmiiamiYI9C3JAn75enaKox216a6jY8lUaT/pyjjwjiTV4NdnV+gs0J0dbiTKVkfpSr+bv+tm8N7PvZxUxPeGc9TixeqfD9E2TjkY9bAhKmj1IbJTpyX/BH015vDUzg3On6A5r1YF2GbAOqEbxCasvKV35O2+vmEYV84SJb0EOcSwtNvp5h8Dy5PbUEmZSYp3ZJGHXeSLYSBIqhhhdIadjcmaU/aKBcZqhdnffGg+yk2qsnr3LwWbKVizh0yxHSXk+4kwHYLZbgwh0G3isMDdTc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(10070799003)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?sCVOtQYJDYn9yN5buvauhjEBOzkVArWhl4mrcEe6J645ZLQbmwJNMsdHopUW?=
 =?us-ascii?Q?P4c2IBTMd0s/NvMV8DsnAeGNTY35a5w7vfGL0Lt/9PR1IXER+0U3BgLXT2ee?=
 =?us-ascii?Q?Y7igV9lMM/DqPqfdgJ99rg6PIHjf1DF/RDD3OV99QYQoL9zpZiDZmvtHW74A?=
 =?us-ascii?Q?lUotcDpdhH4Bfxiq8CXNsbboI36hgc62nYVfRvlTMJH1gxiYJoKwoEZVBssr?=
 =?us-ascii?Q?TxcxgCc9sJDVvQh3TBchHmd+NaSICxSvVwtXg3hJApX3KctUrmqBaZBmn9uF?=
 =?us-ascii?Q?1IxDifZqwKnctXRnAfWM4kQeFguWJv6oBg+SY1VA5q/OPGc2SIT4tlRS1Crn?=
 =?us-ascii?Q?fyoCx4kmMvswU9SSPjXpYxZzYRXMYSpnZM7dp42g1XF8iHZygqOUNSeQLJPy?=
 =?us-ascii?Q?pgfbNoTBdJ69CGrGdW/lkkp7Ltp5nSXcPSjnBehT9kIt0qzy9mPxzxG1NlI3?=
 =?us-ascii?Q?tnKMfPIeJNiKqk/BbkA5KWU9xubL+zIJWsGWiNFum5/03YNGSv2tbMNX+/1x?=
 =?us-ascii?Q?H4DJwhi8ZREnqJZnVzrH2J9ubo0cFERpMl9O3UK7ILU4SfVdts4Q7XrtnfN5?=
 =?us-ascii?Q?+fhnbNW5ecLMYk8++9CTlsNfcgR/c8cW6n+HJgz4LBzdDvoc4wgx2/xioThZ?=
 =?us-ascii?Q?glpAd07KtHknztJ/vAgn+fje8PRGuftNF02QiRUHaJXok224gYfo9UE1CmM8?=
 =?us-ascii?Q?AcT/TMBGjYjNWdUU6e413VZvmJ3zxrdxEV0Y/cJ3SjNbisR8yQLlgmMZWoP/?=
 =?us-ascii?Q?fLvcKyMYr3mqvA2We+KXEuc+75sJSqwpdcQe+zts5loLff3p9iGXo7H0BMPz?=
 =?us-ascii?Q?emcde5WhwRLnz96Kv9+eFAC4BSsR3wO3j3NHOe79O8QZWVkWcGatSlVbGtzC?=
 =?us-ascii?Q?v232cUuRpr65khhFQSh0YPi0aULefXnn6KJNOmPXtyummwxLfs9o9zk6IzHt?=
 =?us-ascii?Q?TChsxVFv6VPLQxjzRVKagrN9D2CZa6P/6ZdetIZFwPaNhledE3yCQJwQypQn?=
 =?us-ascii?Q?gdmRPSLJwFdWHxmaASzD+h/wrancd2nBU48yGUXjdgPhq3SG+yFOFtfwFpGh?=
 =?us-ascii?Q?OAOhA2KR5eA8k9ujga+K5dHvhzi85HEac86EFGSl01YX0h45srPV/XbHY+A9?=
 =?us-ascii?Q?XqQjsd5q7JSd6PI89BGWW+AI8UNdcFOkjzntfA/J50fFRNK+EVN7z/qGAAaL?=
 =?us-ascii?Q?pA7XN0WoHisZJNGnIgBV6Wq5qc+IEyT8f6nEZPusfXEGAzps01aOgVXEhgBF?=
 =?us-ascii?Q?yOf7vacHed77uoO5OerXfAVAZCFbK+BnppNpqZvvpzMEUEITEZ592/F+NpDR?=
 =?us-ascii?Q?/TY5VwUHFrG6UhjP7D7wJ9esvA6W5ayedG3C15moo/uUY0CCnGtRUwlnIvhO?=
 =?us-ascii?Q?Sc+RS3GtzpadeukcorTojh2ChegqoFiZyT3pIkcHaYfWnqPr+ZapJz5vWEfD?=
 =?us-ascii?Q?+J0RvoR4wtwcs4AUzg+mGRIEbet8BeYvStgobBTf8h3BkDEKlUSIt7J+pSfa?=
 =?us-ascii?Q?2fJjW2w6v2gx7bTT2mV+P2fGZXo4nD4zqF87Ow5ILfmZuzAvQk0rVB0NZJZm?=
 =?us-ascii?Q?800Q5pQMcJA/XxMSGs9a4QElMj7zfDYjJvO6uSORPI5KTdfoo9nW2ZGTt1qL?=
 =?us-ascii?Q?Q57zqBFBmDWlGe+Z7mMQslgpoip4vVIpN4liBrtLX9EbXYb78zB0j6kmAtZ8?=
 =?us-ascii?Q?4bsZEW9yPAyDJYno/FYexKIGedGd+p6QOq+s32/o9LRifIkkXtmGVElFv9ab?=
 =?us-ascii?Q?hvBSrvg0VweOSIDusQxmj4vbYE61g3ERUa5WwtW8+nmXdWNkpS4c?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e5b1796-ae33-4bd3-f1db-08df5482e93c
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:55:34.8410
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1ALM81h6vDa5960AXURIzK5ctisBmLSbfsBtFt1Gd/GWilvMkhuNBeL9pFXEGiZb7CDZfKYsY9XuxBwDWh/xEQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4084

On Sun, Dec 06, 2026 at 05:36:40PM +0100, Alessio Maroni wrote:
> Add bitmap_all_set() and bitmap_all_clear() helpers to check whether

We've got bitmap_empty() and bitmap_full(). Please keep the naming
aligned.

I suggested the bitmap_empty_from() back in 2022. Can you pick from
there maybe?

https://lore.kernel.org/all/20221028014834.572819-2-yury.norov@gmail.com/

bitmap_all_set/clear() naming is the absolute mislead.

> all bits in an arbitrary [start, start + nbits) range are set or
> clear, generalizing bitmap_full() and bitmap_empty() with the same
> (map, start, nbits) signature style as bitmap_set() and bitmap_clear().
> 
> Include compile-time fast paths for zero, single-bit, and small
> single-word ranges, falling back to find_next_zero_bit() and
> find_next_bit() otherwise. Add corresponding test cases in
> lib/test_bitmap.c.
> 
> Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>
> ---
>  include/linux/bitmap.h | 49 ++++++++++++++++++++++++++++++++++++++++++
>  lib/test_bitmap.c      | 42 ++++++++++++++++++++++++++++++++++++
>  2 files changed, 91 insertions(+)
> 
> diff --git a/include/linux/bitmap.h b/include/linux/bitmap.h
> index 08de1467367e..feec00b0957c 100644
> --- a/include/linux/bitmap.h
> +++ b/include/linux/bitmap.h
> @@ -61,6 +61,8 @@ struct device;
>   *  bitmap_weight_andnot(src1, src2, nbits)     Hamming Weight of andnot'ed bitmap
>   *  bitmap_weight_from(src, start, end)         Hamming Weight starting from @start
>   *  bitmap_set(dst, pos, nbits)                 Set specified bit area
> + *  bitmap_all_set(src, pos, nbits)             Check if specified bit area is all set
> + *  bitmap_all_clear(src, pos, nbits)           Check if specified bit area is all clear
>   *  bitmap_clear(dst, pos, nbits)               Clear specified bit area
>   *  bitmap_find_next_zero_area(buf, len, pos, n, mask)  Find bit free area
>   *  bitmap_find_next_zero_area_off(buf, len, pos, n, mask, mask_off)  as above
> @@ -576,6 +578,53 @@ void bitmap_clear(unsigned long *map, unsigned int start, unsigned int nbits)
>  		__bitmap_clear(map, start, nbits);
>  }
>  
> +/**
> + * bitmap_all_set - check if all bits in a region are set
> + * @map: address to the bitmap memory region
> + * @start: bit offset of the region
> + * @nbits: number of bits to check
> + *
> + * Return: true if all @nbits bits starting at @start are set,
> + * false otherwise.
> + */
> +static __always_inline
> +bool bitmap_all_set(const unsigned long *map, unsigned int start,
> +		    unsigned int nbits)
> +{
> +	if (unlikely(!nbits))
> +		return true;

This is the caller's error, we don't optimize for this case. Please
see test_zero_nbits() in lib/test_bitmap for details.

> +	if (__builtin_constant_p(nbits) && nbits == 1)
> +		return test_bit(start, map);

I'm sure, test_bit() has its own compile-time optimization.

Even if nbits is not a compile-time constant, it's still worth to 
try this 1-bit optimization.

> +	if (small_const_nbits(start + nbits))
> +		return (*map & GENMASK(start + nbits - 1, start)) ==
> +		       GENMASK(start + nbits - 1, start);
> +
> +	return find_next_zero_bit(map, start + nbits, start) >= start + nbits;

This would look like:

        
	if (small_const_nbits(start + nbits))
		return (*map & GENMASK(start + nbits - 1, start)) ==
		       GENMASK(start + nbits - 1, start);

        if (nbits == 1)
		return __test_bit(start, map);

	return find_next_zero_bit(map, start + nbits, start) >= start + nbits;

> +}
> +
> +/**
> + * bitmap_all_clear - check if all bits in a region are clear
> + * @map: address to the bitmap memory region
> + * @start: bit offset of the region
> + * @nbits: number of bits to check
> + *
> + * Return: true if all @nbits bits starting at @start are clear,
> + * false otherwise.
> + */
> +static __always_inline
> +bool bitmap_all_clear(const unsigned long *map, unsigned int start,
> +		      unsigned int nbits)
> +{
> +	if (unlikely(!nbits))
> +		return true;
> +	if (__builtin_constant_p(nbits) && nbits == 1)
> +		return !test_bit(start, map);
> +	if (small_const_nbits(start + nbits))
> +		return !(*map & GENMASK(start + nbits - 1, start));
> +
> +	return find_next_bit(map, start + nbits, start) >= start + nbits;
> +}
> +
>  static __always_inline
>  void bitmap_shift_right(unsigned long *dst, const unsigned long *src,
>  			unsigned int shift, unsigned int nbits)
> diff --git a/lib/test_bitmap.c b/lib/test_bitmap.c
> index ba09d057f47f..b696166d38b5 100644
> --- a/lib/test_bitmap.c
> +++ b/lib/test_bitmap.c
> @@ -1541,6 +1541,8 @@ static void __init test_zero_nbits(void)
>  	bitmap_xor(NULL, NULL, NULL, 0);
>  	bitmap_zero(NULL, 0);
>  
> +	ret = bitmap_all_clear(NULL, 0, 0);
> +	ret = bitmap_all_set(NULL, 0, 0);
>  	ret = bitmap_and(NULL, NULL, NULL, 0);
>  	ret = bitmap_empty(NULL, 0);
>  	ret = bitmap_equal(NULL, NULL, 0);
> @@ -1570,6 +1572,45 @@ static void __init test_zero_nbits(void)
>  	ret = find_random_bit(NULL, 0);
>  }
>  
> +static void __init test_bitmap_all_set_clear(void)
> +{
> +	DECLARE_BITMAP(bmap, 256);
> +	unsigned int start, nbits;
> +	bool expected_set, expected_clear;
> +
> +	bitmap_zero(bmap, 256);
> +	bitmap_set(bmap, 3, 17);
> +	bitmap_set(bmap, 60, 12);
> +	bitmap_set(bmap, 128, 64);
> +
> +	expect_eq_uint(true, bitmap_all_set(bmap, 3, 0));
> +	expect_eq_uint(true, bitmap_all_clear(bmap, 3, 0));
> +	expect_eq_uint(true, bitmap_all_set(bmap, 3, 1));
> +	expect_eq_uint(false, bitmap_all_set(bmap, 2, 1));
> +	expect_eq_uint(true, bitmap_all_clear(bmap, 2, 1));
> +	expect_eq_uint(false, bitmap_all_clear(bmap, 3, 1));
> +	expect_eq_uint(true, bitmap_all_set(bmap, 3, 17));
> +	expect_eq_uint(false, bitmap_all_set(bmap, 3, 18));
> +	expect_eq_uint(true, bitmap_all_clear(bmap, 20, 10));
> +	expect_eq_uint(false, bitmap_all_clear(bmap, 0, 4));
> +	expect_eq_uint(true, bitmap_all_clear(bmap, 72, 20));
> +	expect_eq_uint(false, bitmap_all_clear(bmap, 120, 16));
> +
> +	for (start = 0; start < 200; start++) {
> +		for (nbits = 0; nbits <= 256 - start; nbits++) {
> +			expected_set = find_next_zero_bit(bmap, start + nbits,
> +							  start) >= start + nbits;
> +			expected_clear = find_next_bit(bmap, start + nbits,
> +						       start) >= start + nbits;
> +
> +			expect_eq_uint(expected_set,
> +				       bitmap_all_set(bmap, start, nbits));
> +			expect_eq_uint(expected_clear,
> +				       bitmap_all_clear(bmap, start, nbits));
> +		}
> +	}
> +}
> +
>  #undef TEST_BIT_LEN

Please also add a case in test_zero_nbits().

>  
>  static void __init selftest(void)
> @@ -1607,6 +1648,7 @@ static void __init selftest(void)
>  	test_for_each_set_clump8();
>  	test_for_each_set_bit_wrap();
>  	test_bitmap_find_next_zero_area_off();
> +	test_bitmap_all_set_clear();
>  }
>  
>  KSTM_MODULE_LOADERS(test_bitmap);
> -- 
> 2.56.1
