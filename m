Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797271325;
	b=0iGJ8JBZtl5l9uIOUD0Wq6aEgEncI+RSyniFxFXV+N7ZlKXf6wl/Am4VshqM2rPNWn18
	 MVQ19wkmnR/XKRWNSYgIndUkr1DODDgmZ+hQy9po4MQVoXBqlGew+0YAzUuK+IuGizWDH
	 h7LMc9JrIuRDd0vVZ2PNdYFQwnFER6bBGcEmVqDzGMTuyVQTTzJinI30Nm0VlrbLYuYTD
	 tOvjAXBueq0E+G61J6eq5zwZp6LR11gzIn9Jf144Hvw1oJeT8+VjMDn8R9KCUtzDJNmCt
	 FW0FQtesJGJ711XGLu9cJNAaGx6v80X761cE75gHbMVqZY/PYPjKhcALHo1bsHnHOFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271325;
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
	bh=lm6qH0Juf8PxN9SIfMVjLKmwVWkkcmZaa13vkZhdPuM=;
	b=z3FzQiNGYnW2Sx7KIgQ0lIrVYgWi4nhmVnaUZtUc+DOxaRNyBaghtgc657Pndo4oTkKD
	 zEHi00j3pFELniA32G0CrBkXcWBAd0X9R44pcAqMzOU9Np/+RmooKEpFG8yXOO3+mULDk
	 Eh+3N6bltJY4SZsAjJlZUQafE/gY/7tG4Dl0veAKlwF8zURRp3EdUTZ3U2JFS6fnRlCK5
	 GlVOZ188ewJi5EUJDSUfluB/cN2PKYGZJvYUaCgxKRQOId1N6XebqLspQVuZrQMY/LSVs
	 XGYHCZw7XJgETYCMfslBS/1rEOetmMSaftAdL9lcxqDI0OQW9TCUHLhbuWSCfnqauEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kSkUsuX6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.55
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010055.outbound.protection.outlook.com [52.101.56.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 087B5606A32E
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 18:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 087B5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kSkUsuX6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uOxp7OjwJogYN47x+mxlFwBfZNdAAdoeShMceIhrDVwYiBKfTr1MO5mN1eKehSB2kik+68fs2uXA0itCDrZPoajAhjw1s92vkhcTdLA6eA6CKk2Sd4MQa0q5nN8Zy5mIAGSZFmcnBRyGG0u6PgUQ4tvmhKNkleL/p9VcxXlvh8G12NwhHLLyn190AVcmv+Q0Repk68o3lC7JD/krWoI0/lYWD70+GPAepJHWIdPUHtAgC98SwUkH7AuQGV//lEyuJuXWzd8bWtOPP5hr2qNtUPIXsMiMcgXux7EmTcaB68SYLQCcDELKPF+DOrhbTSvjzamzG69Um+N9TsgVVs2vUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lm6qH0Juf8PxN9SIfMVjLKmwVWkkcmZaa13vkZhdPuM=;
 b=Z6cRiU1eWmUa7jZvGkBLcZuzZiSJY/1RsTJ0AQof4xRtsSTkm5LgEUDry45n44Mo4MvyFqRRFbwUCjiAmk9lEIR42lvXg7hcmwiGQSX0m4pdpdSfQ1dAVhEKcmD7P9/NWU8Mme4xniwi7Mv1jqfHe3IR9BqfdWZiWCRxslkbTEWsMNg00KIBIEJR0+MbDNQMSLW3wzkym1MUoiUgxmdcZGRt+TjpKw4iEvrS3ObSWOYv+qcprO/YFFGtRWA3tJJDqmfCZSHTV6R0RPl4xGnh5Z21lrMV4l4I2mjHCBpZuUE/2fJD8DfyNA+3+3zpDrgxdwlGqnEXQfdgRbcDdTVOVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lm6qH0Juf8PxN9SIfMVjLKmwVWkkcmZaa13vkZhdPuM=;
 b=kSkUsuX6Krh3OJ8Uobrk/KFr8y5qvn609bf5sdjLhMTPns5uuA5J8mzfGDAMpJb7O8tXRkhW/La43v9bwRh5v9lx+0L57QSdNqo4QPTgTbp/CfWBk9AqSYZk6dP2cyY7b7xTlanTlThBU1iHNYw4gcK7GfCHNyOEpF55lDCKXzuAJiUyJeBOCl8Oe3eC3dfYajYXinaRPIn6QkcAMeG5+7CEdasJjT4DFa7vd1lJYvWpF0pSlrfUH/fVZrqrrR9M7On8GI8gB8g3b+UFU4Ox7WnApNwQLK6Gud8OpbLdPg5BnCHrsY6ohsX98vwd7nYL4ME02kYofQ5d8GgniEfCGw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by CH2PR12MB4037.namprd12.prod.outlook.com (2603:10b6:610:7a::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 18:01:58 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 18:01:57 +0000
Date: Mon, 14 Dec 2026 13:01:55 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Alessio Maroni <alessiomaroni0@gmail.com>
Cc: yury.norov@gmail.com, akpm@linux-foundation.org, david@kernel.org,
	mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
	linux@rasmusvillemoes.dk, xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org, virtualization@lists.linux.dev
Subject: Re: [PATCH v4 1/2] bitmap: add bitmap_empty_from() and
 bitmap_full_from()
Message-ID: <ayAvE_L7QvmKaV4g@yury>
References: <20261213165818.8642-1-alessiomaroni0@gmail.com>
 <20261213165818.8642-2-alessiomaroni0@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213165818.8642-2-alessiomaroni0@gmail.com>
X-ClientProxiedBy: MN0PR05CA0024.namprd05.prod.outlook.com
 (2603:10b6:208:52c::32) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|CH2PR12MB4037:EE_
X-MS-Office365-Filtering-Correlation-Id: 7c2f1eb6-07a1-4c80-c207-08df5a0c5838
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|10070799003|376014|23010399003|7416014|1800799024|56012099006|4143699003|11063799006|22082099003|18002099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261009223027099003|261022075727099003|10067099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	7qR43E0uPq6pk59Bhs6yI+LbpbueMNTmCSg+rCNXffsrX3eq1TaDOFOrv2Oe8/cF/0bxr/0KR161OT9MEY3wRjjtOQxmifq6ULaI6Dr/tc1ksIgyWBW/iYAxwYbPUsJX+dQnc9ZFrAN2II20PlrHXCdSdJ67M67TyXvanrgZd+w/1/QWCOhZiaRpyowf9cQ8dvSok2tqj/i05kf7fJpWg52Dgu2LqQdsRNspij5MXPaV4SJu3Fg9XQbqmUKcF0tH3oj/YhfG/RYY41rxl538Y0vQHOK37t0JvCgxRzw2fy4VN35ctRGFgk1DUVKKuXKxOSmPUltyH+IAjJUyi1JQCfyi/yS5xr5SODWZVUNPDtoqLeKaWZ3gEWZcnd+0yoXIvtMjr2cfRCFI0GzsymQXXaI0edfSbbwFHETIFL1Jx7XyUuK9mqjjdJKVrxOJEp6huOg3f478xSO0YlniqzFnwrUBmp4CI5uOMQCCCl4/aRDGDT2r9RQI+X7RYFMiEYB/dKK43eylr/DQez7uQUAOPM1NlSG9canZVw5xkXciStKmT4o30JDqybEnStsOVlrQcmAZsoQpSDLTEruv2apjME/uK3BkidmwwaKauUDSrg2NmCO2NYbiaWTqS6sc+s2IvsJmCO1QwSKXrmFureTr8lkFzNWAX1CsCQWKH9Cqy+g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(10070799003)(376014)(23010399003)(7416014)(1800799024)(56012099006)(4143699003)(11063799006)(22082099003)(18002099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261009223027099003)(261022075727099003)(10067099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?b45F2htKEOL1puNiDsA+GH6hLM61ipJSVvNx5jU6YbX/HgXeklvzpkvcCHGg?=
 =?us-ascii?Q?6/6E/06lhRzW4k8Nu/ajamxZScEZ+Sq0tYbm7ST905RdqB7g1QNZd+Fs/fZ8?=
 =?us-ascii?Q?4ucwgxNG5AsBt1TjVX0s/BiNU9XLuXCqQZy2grMAZY/Moqm2ElcE4ckjIPRb?=
 =?us-ascii?Q?Cz1DRiPVe9yS3nuP6gArYJypfm9zk1oBAcK5yfDKAOQ9K3LqlSTKJi1l1d08?=
 =?us-ascii?Q?rt2FUkwaGFdDXQmQEkxHQGVR3j6whHqu0ic7q42t5dGj5g70C3e9Gmh4Q5rz?=
 =?us-ascii?Q?iCi5M/fVjDiGJbxy9hgGbE3KvTImvC/PdqSaJD2w6fRcpKpF6QpsMCz0bhUP?=
 =?us-ascii?Q?fpIdvX25eNbHwebwVp9BtUGhOYQOX6LWbGncZWxQyfzcqY5RyqY4dOKtx0tx?=
 =?us-ascii?Q?Rkx6+buXTh9Bfh/nQVOf3yzwTPKS2zN7sUu/0+p6bosw2NQjVI9QpaZ/g10p?=
 =?us-ascii?Q?y2voyVWsCMhpmQTJVGNlDy2kMs+Fr8/C8xDusGRNBDX9qBnypJ4qItYi+tuh?=
 =?us-ascii?Q?MfZ6tYvCNkiUi5/0xlvfo759dZuMhDnJk9/xHr+d5dJz8v/KVo/upcgVA1fH?=
 =?us-ascii?Q?MxS2MbFZO15yoKvPFD8HfL89lD0WqM6II905xv3q7GDpIZzf2bji46Qj0bk2?=
 =?us-ascii?Q?c5DppfOw79gd29+IWWVfp/1PwRezUJMJlwk/iS6HG/qfNprY2jvJdXfqOFMM?=
 =?us-ascii?Q?XnaWAZNs8zCwtmnjWL434SdPO4rQ4sEBwNhUDtN1labiD/cP6cUpBfTuUNIP?=
 =?us-ascii?Q?nS8YDiG0qGJlYoqp1Ht9iJVmi+m/TGo/7CehdfIWopabZ/0A/GhD0rfb47V+?=
 =?us-ascii?Q?OazfbbEwvgQ6p1mTK+IbL426GtuJJ6OjBohnCvWvqyulLF9I5zrFtO0IlD4k?=
 =?us-ascii?Q?fUZ8/loORP+GWEAmkWvLkKwuXxjVsTvxs5ka7J6Pc67O9PAfhggv/9N1R2ZB?=
 =?us-ascii?Q?Kui8W6zlJ67DaNbDT02x+Dgh/PYq6nQ8RFs8We7eLUK0mAePBzBq8TXYk/fi?=
 =?us-ascii?Q?YL2XQpUWv52d7Ot4P/52LosGTzSS7V2dQP0eNw5+Xm2KFctTXQh7EeaQkZjo?=
 =?us-ascii?Q?Hl7dx9kpUe7DzWhjTtNy0Xsu+k2bukUWYmivOk+t/T4VFgUrfJhNWUZGul94?=
 =?us-ascii?Q?nL8dMYZPzjHAcpup8ckfhKbUBRObGGFnYD4S01XxQ43KRj1aLnPzUO371NTK?=
 =?us-ascii?Q?tAzrf3Weuwcdxfu1D6L8IXQzLmqiVanR1lWoHFeuqQIkAfXDN4V0sLSI9PKZ?=
 =?us-ascii?Q?YXg9MsY/6EKr1v3/bT8moJCuyNA+nntBFVToLOyTZNzF1NZ2c5hZRPjKZEZ5?=
 =?us-ascii?Q?WwU9dyjmc9DWvhsU0r/NC843aQHguU0gV/I+Tiiyh3TV+PK14Cxg069rhwsp?=
 =?us-ascii?Q?zGov3AYsk6myMTizla7vUVvKnOGQ1rqSN0fIt9SwYIsXBpKHrhhTwuYES0DP?=
 =?us-ascii?Q?wffIuw20TkK/rvBP8+2nrrgy33g3TH8thN3Q5fCQo3ZY6XVWRDkjrUsyIdy1?=
 =?us-ascii?Q?+cYcYm2zgHw3ADJwSQUhnF20c4ZKAYoPlap5QKtmCRWqQhFULPF2h5wPfmTB?=
 =?us-ascii?Q?QhwLWj4kDpW97Ybv3eo4kY4giZK6cK/hwH9OgFpL8Z5x3Es6PSezhECVuoaa?=
 =?us-ascii?Q?3MjGr5sp/7uD/iCtT3oEV4izja2a13HyU1TlgPyq0PSgT9GPnfEcAk04ep5k?=
 =?us-ascii?Q?H5GuXM4aBqf6jFGrqOfiOw0oaszZDSeXYsXcbT3HG9hvoBSnBlid3zddlc6L?=
 =?us-ascii?Q?iH7ijkWqPkeOFutiBXP6zdtcozyssYwjM2Si78pzvbCwGj6nvg2f?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c2f1eb6-07a1-4c80-c207-08df5a0c5838
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:01:57.8735
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 91FAh8uazf9K+JgyMtdH3gaMVTaNvYGvf4knORDCLuzSl1ycuQGF0CpB7Ybv56gVQRX1CDy2sym2v0fxxZfk8g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4037

On Sun, Dec 13, 2026 at 05:58:17PM +0100, Alessio Maroni wrote:
> Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>

Empty message. Did you run checkpatch?

> ---
>  include/linux/bitmap.h | 51 +++++++++++++++++++++++
>  lib/test_bitmap.c      | 92 ++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 143 insertions(+)
> 
> diff --git a/include/linux/bitmap.h b/include/linux/bitmap.h
> index 08de1467367e..22e163260edf 100644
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
> @@ -576,6 +578,55 @@ void bitmap_clear(unsigned long *map, unsigned int start, unsigned int nbits)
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
> +	if (unlikely(start >= end))
> +		return true;
> +
> +	if (small_const_nbits(end))
> +		return !(*map & GENMASK(end - 1, start));
> +
> +	if (end - start == 1)
> +		return !test_bit(start, map);
> +
> +	return find_next_bit(map, end, start) >= end;
> +}
> +
> +/**
> + * bitmap_full_from - check if all bits in a region are set
> + * @map: address to the bitmap memory region
> + * @start: bit offset of the region (inclusive)
> + * @end: end bit offset of the region (exclusive)
> + *
> + * Return: true if all bits in [@start, @end) are set, false otherwise.
> + */
> +static __always_inline
> +bool bitmap_full_from(const unsigned long *map, unsigned int start,
> +		      unsigned int end)
> +{
> +	if (unlikely(start >= end))
> +		return true;

This is already covered in the outlined version. You only need to check
boundaries in the small_const_nbits() case.

> +	if (small_const_nbits(end))
> +		return (*map & GENMASK(end - 1, start)) ==
> +		       GENMASK(end - 1, start);
> +
> +	if (end - start == 1)
> +		return test_bit(start, map);
> +
> +	return find_next_zero_bit(map, end, start) >= end;
> +}

Suggested-by: Yury Norov <yury.norov@gmail.com>

> +
>  static __always_inline
>  void bitmap_shift_right(unsigned long *dst, const unsigned long *src,
>  			unsigned int shift, unsigned int nbits)
> diff --git a/lib/test_bitmap.c b/lib/test_bitmap.c
> index ba09d057f47f..e4329b19e998 100644
> --- a/lib/test_bitmap.c
> +++ b/lib/test_bitmap.c
> @@ -1541,6 +1541,11 @@ static void __init test_zero_nbits(void)
>  	bitmap_xor(NULL, NULL, NULL, 0);
>  	bitmap_zero(NULL, 0);
>  
> +	ret = bitmap_empty_from(NULL, 0, 0);
> +	ret = bitmap_empty_from(NULL, 5, 5);
> +	ret = bitmap_full_from(NULL, 0, 0);
> +	ret = bitmap_full_from(NULL, 5, 5);
> +
>  	ret = bitmap_and(NULL, NULL, NULL, 0);
>  	ret = bitmap_empty(NULL, 0);
>  	ret = bitmap_equal(NULL, NULL, 0);
> @@ -1570,6 +1575,92 @@ static void __init test_zero_nbits(void)
>  	ret = find_random_bit(NULL, 0);
>  }
>  
> +static void __init test_bitmap_empty_full_from(void)
> +{
> +	DECLARE_BITMAP(bmap, 256);

It's your test, and your choice of the bitmap length. But we usually
pick decimal numbers, not hex, to highlight that the API is not
restricted with the length alignment, and maybe catch a couple corner
cases. Maybe 300?

> +	unsigned int start, end, bit;
> +	bool expected_full, expected_empty;
> +
> +	bitmap_zero(bmap, 256);
> +	expect_eq_uint(true, bitmap_empty_from(bmap, 0, BITS_PER_LONG));
> +	expect_eq_uint(false, bitmap_full_from(bmap, 0, BITS_PER_LONG));
> +	expect_eq_uint(true, bitmap_empty_from(bmap, 8, BITS_PER_LONG));
> +	expect_eq_uint(true, bitmap_empty_from(bmap, 0, 1));
> +	expect_eq_uint(true, bitmap_empty_from(bmap, BITS_PER_LONG - 1, BITS_PER_LONG));
> +
> +	bitmap_set(bmap, 0, BITS_PER_LONG);
> +	expect_eq_uint(true, bitmap_full_from(bmap, 0, BITS_PER_LONG));
> +	expect_eq_uint(false, bitmap_empty_from(bmap, 0, BITS_PER_LONG));
> +	expect_eq_uint(true, bitmap_full_from(bmap, 8, BITS_PER_LONG));
> +	expect_eq_uint(true, bitmap_full_from(bmap, 0, 1));
> +	expect_eq_uint(true, bitmap_full_from(bmap, BITS_PER_LONG - 1, BITS_PER_LONG));
> +
> +	bitmap_zero(bmap, 256);
> +	bitmap_set(bmap, 0, 4);
> +	bitmap_set(bmap, 12, 20);
> +	expect_eq_uint(true, bitmap_empty_from(bmap, 4, 12));
> +	expect_eq_uint(false, bitmap_empty_from(bmap, 3, 12));
> +	expect_eq_uint(false, bitmap_empty_from(bmap, 4, 13));
> +
> +	bitmap_fill(bmap, 256);
> +	bitmap_clear(bmap, 4, 8);
> +	expect_eq_uint(false, bitmap_full_from(bmap, 4, 12));
> +	expect_eq_uint(true, bitmap_full_from(bmap, 0, 4));
> +	expect_eq_uint(true, bitmap_full_from(bmap, 12, 32));
> +
> +	bitmap_zero(bmap, 256);
> +	bitmap_set(bmap, 3, 17);
> +	bitmap_set(bmap, 60, 12);
> +	bitmap_set(bmap, 128, BITS_PER_LONG);
> +	bitmap_set(bmap, 255, 1);
> +
> +	expect_eq_uint(true, bitmap_full_from(bmap, 3, 4));
> +	expect_eq_uint(false, bitmap_full_from(bmap, 2, 3));
> +	expect_eq_uint(true, bitmap_empty_from(bmap, 2, 3));
> +	expect_eq_uint(false, bitmap_empty_from(bmap, 3, 4));
> +
> +	/* Single-bit fast paths: end > BITS_PER_LONG */
> +	expect_eq_uint(true, bitmap_empty_from(bmap, 127, 128));
> +	expect_eq_uint(false, bitmap_empty_from(bmap, 128, 129));
> +	expect_eq_uint(false, bitmap_full_from(bmap, 127, 128));
> +	expect_eq_uint(true, bitmap_full_from(bmap, 128, 129));
> +	expect_eq_uint(true, bitmap_full_from(bmap, 255, 256));
> +	expect_eq_uint(false, bitmap_empty_from(bmap, 255, 256));
> +
> +	expect_eq_uint(true, bitmap_full_from(bmap, 3, 20));
> +	expect_eq_uint(false, bitmap_full_from(bmap, 3, 21));
> +	expect_eq_uint(false, bitmap_full_from(bmap, 2, 20));
> +	expect_eq_uint(true, bitmap_full_from(bmap, 60, 72));
> +	expect_eq_uint(false, bitmap_full_from(bmap, 59, 72));
> +	expect_eq_uint(false, bitmap_full_from(bmap, 60, 73));
> +	expect_eq_uint(true, bitmap_full_from(bmap, 128, 128 + BITS_PER_LONG));
> +	expect_eq_uint(false, bitmap_full_from(bmap, 127, 128 + BITS_PER_LONG));
> +	expect_eq_uint(false, bitmap_full_from(bmap, 128, 129 + BITS_PER_LONG));
> +	expect_eq_uint(true, bitmap_empty_from(bmap, 20, 60));
> +	expect_eq_uint(true, bitmap_empty_from(bmap, 72, 128));
> +	expect_eq_uint(true, bitmap_empty_from(bmap, 128 + BITS_PER_LONG, 255));
> +	expect_eq_uint(false, bitmap_empty_from(bmap, 128 + BITS_PER_LONG, 256));
> +
> +	for (start = 0; start <= 256; start++) {
> +		for (end = start; end <= 256; end++) {

end = start + 1, please. end == start is something to be covered in
test_zero_nbits().

> +			expected_full = true;
> +			expected_empty = true;
> +
> +			for (bit = start; bit < end; bit++) {
> +				if (!test_bit(bit, bmap))
> +					expected_full = false;
> +				else
> +					expected_empty = false;
> +			}
> +
> +			expect_eq_uint(expected_full,
> +				       bitmap_full_from(bmap, start, end));
> +			expect_eq_uint(expected_empty,
> +				       bitmap_empty_from(bmap, start, end));
> +		}
> +	}
> +}
> +
>  #undef TEST_BIT_LEN
>  
>  static void __init selftest(void)
> @@ -1607,6 +1698,7 @@ static void __init selftest(void)
>  	test_for_each_set_clump8();
>  	test_for_each_set_bit_wrap();
>  	test_bitmap_find_next_zero_area_off();
> +	test_bitmap_empty_full_from();
>  }
>  
>  KSTM_MODULE_LOADERS(test_bitmap);
> -- 
> 2.56.1
