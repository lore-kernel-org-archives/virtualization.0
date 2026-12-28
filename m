Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798435902;
	b=oTHpphSyVcCOjb7PirsjkjpnOjm9+yUHeqvpgbxiuqFTJkhnkupHp9GfNunN6H5QvRVz
	 KccaclhDPpQpknvuMCR6hFBX/lThrPD/5MK1amhQ9mFhnBoTTlO3R1rsFYgZwV1c7Ccw4
	 gm6dICfducxuMSdohV+O6cy79GsPAp7C4DYowzOkwRgoBUoJdZ16umkDuA71DLJCZFl1m
	 tK2orxsHsE67H9dtyL49BeaCtDovfOrfxyqJJfEsD6TGFU+HhcTjSDo6rkegbgUEHyEm5
	 +P+3YbaUNUlrpt2XLaBBI6NarhQgvxmp5P/W9KQwRlL90hICkwpBa37Kg8eOmrGvbeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435902;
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
	bh=LJPeRoepdRsqsHoABORyzFBCrGhQYMnkRjLYm5s4YdQ=;
	b=aU83mYZKZKnqEQLRa4vzvG9vHhx/FEJBNWJ7azhtIMdGq/6qjeGQPZ43/VgqvOtiytO2
	 EpyZVDkDzA1ahqA3Ni6wGHtBmABDGValPVC2ZR26VfFh38v8fZDI7vzLvRLMmmdFcAuAP
	 aRBFnRBlmOTCcAf/eDAkO9k69IZlYkA85cRfXWZDl8BbwiYaoVjIZYm3dXsPJ0br1LZU1
	 6BME6etaXTf/QDUYpPDi0hnSknLrdlMVyuAv+qoCxNnLhYBfgRtATMVPrQrRh2BAOrEWb
	 95ae+x0LjEbGIYRPqv9eDRed3r0PxqrIxdxEmIQ+lVEirGRVZueSAfQJaMhgSG5y/wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PeM6Bqg9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.11
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010011.outbound.protection.outlook.com [52.101.201.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C05C606A682
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 05:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C05C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PeM6Bqg9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZN7ln2ADqppdPfGC+UutN4aDuHWoe8J+mmqiy9+kpMwpXeZq6NI2q/1CI5B4b4uHpP+py+9LpkSZzZlz+ApxmWfp1rtxLRrYqv6LVP0Kr59IvSNz1CLz0V34vmvw4a9QqtDWcj9+BN1dhD9nDwhs5d+q1TE1i0bs4dktfpzJZIEmoiJOt2/pHAujmSSh22zgQQSwpWRF1S60Nk/3HrJV/fk07zdcpbYrTgvQKqSeZCbXZ09WnXuOy5GAzfIwfQJhl46/BVfKm9NMncronYZqmpw//lYswfLDrrVU1nuYcuofgS/V1Baplu7a0XM4BAMoDjw+Ed5k6FIzmzMuMklVmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LJPeRoepdRsqsHoABORyzFBCrGhQYMnkRjLYm5s4YdQ=;
 b=t/OpfTWZ71fd9paO/o+4ALNSZyFF+0CUpoTN+hFVUb16NbipdLhLwdDtDZ/bxkydqgnmR+jCg7dYGLcnYHkLyI+cmFop9MLVwdVt+de8+o6Vchcklqy+Mv56PrbTMFKTsoOElwtI9BfIhB0421+xQVuAIA0x80TlT2bN20DC/qJfS2uVpisNXfSnFmlHLUkJ1pWWGyXW2E3ty1j2f+KtlH4zxGAnuc24IpLqRqnof/aO+x01MmA8978YiNbsIWiWH2FPSohehxcbn0gNsiimvjHuEuavznq+uaXPC4z4d/PeI1J3WwA+gaO8ARTRv+ojXiCXfm06kym0NNN7hXjymw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LJPeRoepdRsqsHoABORyzFBCrGhQYMnkRjLYm5s4YdQ=;
 b=PeM6Bqg94Fmg2cn0uluOvl24A/IFydu07DFz0tgdsEPEJsvE1cez4Ex6So4A2uJ5KsW/BuGwqSsj6lJinCLHsf7U/QnAt+o8GL7YDN1MtlVk7qDHPn2gPOOes7sMuBZZX0csWHBkPms+v5UOMruVUqnxJL5zztXZ11kGCeClGHD06BQNsxgok8gF8Z8kz38yZkFyHJl0rgdCCobNoMFclQ4Trn1RF3jfgRIl1OgSProf9txPyQBjC6wlhOEUyx+mS1mM7UzjopRqw1CDZF+asDgJDsyCIYbnOvoqXLcahspRjzBN63Nqcf7bhqblMw3NkJcTTcPQVyCbqE7I7/cZHA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5705.namprd12.prod.outlook.com (2603:10b6:208:384::5)
 by CY5PR12MB6477.namprd12.prod.outlook.com (2603:10b6:930:36::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Mon, 28 Dec
 2026 05:31:38 +0000
Received: from BL1PR12MB5705.namprd12.prod.outlook.com
 ([fe80::9f7b:f445:12f2:f2b4]) by BL1PR12MB5705.namprd12.prod.outlook.com
 ([fe80::9f7b:f445:12f2:f2b4%7]) with mapi id 15.21.0755.011; Mon, 28 Dec 2026
 05:31:38 +0000
Date: Mon, 28 Dec 2026 00:31:36 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Alessio Maroni <alessiomaroni0@gmail.com>
Cc: yury.norov@gmail.com, akpm@linux-foundation.org, david@kernel.org,
	mst@redhat.com, jasowang@redhat.com, eperezma@redhat.com,
	linux-kernel@vger.kernel.org, virtualization@lists.linux.dev
Subject: Re: [PATCH v6 1/2] bitmap: add bitmap_empty_from() and
 bitmap_full_from()
Message-ID: <azH0OE_0QEitcWjn@yury>
References: <20261227180344.65232-1-alessiomaroni0@gmail.com>
 <20261227180344.65232-2-alessiomaroni0@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227180344.65232-2-alessiomaroni0@gmail.com>
X-ClientProxiedBy: BN9P220CA0005.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:408:13e::10) To BL1PR12MB5705.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5705:EE_|CY5PR12MB6477:EE_
X-MS-Office365-Filtering-Correlation-Id: 320d6b57-bcee-47c9-b1fa-08df64a3d858
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|261022105027099003|261028144727099003|261026140227099003|6133799003|56012099006|4143699003|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info:
	Jr2yON86H2eYNIbjyAu5E2fhV+dy6QXM7BAYq4aMoYX8i8orbp9gks37B3CP09hcdhp2s51KYO4pt1x98WHCGL2Teo/vb7FzXYzMQi5LTfZlM5wX3r4OmXtEFFc/lxLnXjGyHuGSdo63szjiRHWmltsJcBLa+W1bWYzSljWTQOAkWDTXDX8gE7sNNqxWSOiWW5tOsItXpAj+HmenhzgL/hZfLFI9quhJW2cv3OzVAxWe3KdlgKpOTHJWp2t0z61/Dxhf+0/SIBimSpWgDZXC438arTYuciOi0jMFmyPUg226mM0QnNKOvagev6Apv+7/F5O6NbGjYdQiw+piKtEJ/vdKrkX6PL2wFw4WpmS4nHkJlTm9/IeKXWmK24RYcsNFhTi8iIDOTiiYx7Z/8RYylJqdx+gjI3fYBHElPot9WZTefMxChGapohRYicMtSUK1UW0/fl0/PB/zq0UUjPRIcynL7RGY7R9nyOrBdNdbLCnMDFvO5Q2LYbs63t305nvP7+gEl3h5OsrCfPseJfE/IS2JsmGqN1J1aJJaaVFKOERXcJlROoYAXZnFCwYpG7Oaeg9NMmDtmKi+yebe75QUZMcW3w2Bqo0KBtiwzsgtNRd/xD/cYSaQmk/Ho7S3LCG1lKD0w6VUMpM0RDkz+HIA6oh9DBf3TtcWcWOqyD6qSgo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5705.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(261022105027099003)(261028144727099003)(261026140227099003)(6133799003)(56012099006)(4143699003)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2J1oRbyPLqEpMAUW5O+NY59EXZnhtfCJ3UmhSExhSZFq2Al6Hawr28YyUFAK?=
 =?us-ascii?Q?CPMLDjbcZNqY/jvc85NvTUJZYBWdojgYqYmo3K+oGQkIvjfdcMbHSTGqqydy?=
 =?us-ascii?Q?8coVuR0+9AEjbgg3EKtt8JJaLONrQ+dd5Jlm6JDXgoU5mtbz+dQiMhr+KQzO?=
 =?us-ascii?Q?8w0dvp3SrIgI/lCvZTV8VV5Vx3jTnhmjV7EbC0OyUwe8ICj3cO6Vp4/qRAx7?=
 =?us-ascii?Q?Qpo82/y5VqoAqHN75lY7hklAPRGrS5bFbdwLkT1A1nPCtZgr66NOHmxLajzn?=
 =?us-ascii?Q?zifqT3omEPf366fifpxjmjhJzRbL1xzMeVaiBb1I0IEunNWvuzutQV/JS9Py?=
 =?us-ascii?Q?sPoe9JbCsBaLmhdk+EmGkkOBaMHS7zNEumptGTe2Nyyh9Mg4Ba8ALBltr/F8?=
 =?us-ascii?Q?FTVyq3zAMoRhul8oA6+TEIigH5l07Q5GDg7/AWd3silW9JK9mhmw5LjkSRkX?=
 =?us-ascii?Q?FquC9SLPDkpd9f3lBUpvs1wI53kXlQGffaSNEXAqQU7Vuza2obG94w64VFy6?=
 =?us-ascii?Q?wWyflhAGVMcIbHs6dNNHACUyiBOIcWMewijgqG5uvfbFZXU1ZqXlGqB9Di/9?=
 =?us-ascii?Q?kbL+dkyOEfjO3EAX+orekU0x95PvjiN7IVNDWqfnYpmZWuKgw71jYo8sBTie?=
 =?us-ascii?Q?1Qii9sPFTJ47A5SezV/X3yyx8+h9NGewWS5odK7HaEnpz08ZFz8WAqw50+Re?=
 =?us-ascii?Q?NT6CQG6k0tyLBBtgYzuZtIyE6bAj3qWQUUKnTcdF8nTwKXY7DJyDHKmH5RIN?=
 =?us-ascii?Q?PAxJRjkXCmlmWDM1FQafyroGbttbIcOj+pJS2CbB6Gah1yx0lZ6iH6i3UaP+?=
 =?us-ascii?Q?nmB7OGIABhwOetQb60+pZ3geBSXt3bNr6uA2U/uIN7lOVOA3U2popxKn6sBF?=
 =?us-ascii?Q?PUty70kkdM7SgjQOcI6Z/Zb+NjsWful44Q2pMoabwUvlv+kT8Ar+/eg/uIIo?=
 =?us-ascii?Q?XhEx6fnBaT2fzt3yjn4THoh9V3KnK7vDFsQJsaoKMw0WNjUMr6P9gz1e9IfQ?=
 =?us-ascii?Q?8agnOnsaEbl5qo0+ZIXRXu+oxT6qewp5ps36jGpbXXvR66WZ5GwWIkTRhbhA?=
 =?us-ascii?Q?XYkQXUEqL4hIkvpU8aE5NFwqZwxKbTqN1Adu5ptSknATnqtbRT6c41WC/zRn?=
 =?us-ascii?Q?wswOq6j41DX8wZYa1+Jqh5N1TCO+r7NTP080uG6cbfHGh6FkH5KPsw819osF?=
 =?us-ascii?Q?HsJORQ48196Q0I6cM/F5FpOXs9o9g+BaSUUCt45b7uQS7/IkCWEUn13rovaH?=
 =?us-ascii?Q?X9bUXUIp2z9j+FGBhiiWUZYCD0Fbyrb7YuvFXEzNylORb/KLTPvvfw8BGVcb?=
 =?us-ascii?Q?cusYBUTEGIcOrUDCQT8H1ufPpWpEbqFSLhun1351gFzYdlvXn2ET8NW+wMtc?=
 =?us-ascii?Q?GdforHMcTHP5OMbUOfobfICzaCAjo586cXVBuvjUuc1X+ulBHD6AYP7TZpF/?=
 =?us-ascii?Q?9OB49ZK0ar5qMVkDZ++4pFtDQG7nNA6hrpsPFbcZ7KPZZwvvDOgzO0vaxu1p?=
 =?us-ascii?Q?NLnKVqrNscK6135qJENt+wVc2MZEEFZDKwsTatg25XfPVQFwFihfPNVDoRr8?=
 =?us-ascii?Q?GDKvDRdG/1vo/hi5ATM3enE5hnIfrIAyRolEzCAUCHHxBbNjGyows4mavAuh?=
 =?us-ascii?Q?8g8I2vtEO9pO7Xha3Cf6EfJABqtcBJKDEXobfocwWemjRbKw19igGvHtSwj4?=
 =?us-ascii?Q?FfW2SsPupso1ARbfpHVFpcd371EcmaEgjd1GiCMXhJajYM69sUeLjp6/m5+1?=
 =?us-ascii?Q?JTJ2oLOW7w=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 320d6b57-bcee-47c9-b1fa-08df64a3d858
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5705.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 05:31:38.3571
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K475eeXucJkVOHU/W4tKGaF6xh9Mo7P/GN/IzKXXNz0UWJmEuOspMg17Z7GrjPDYVghtdWAS1uHGTNYoIl+E2Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6477

On Sun, Dec 27, 2026 at 07:03:43PM +0100, Alessio Maroni wrote:
> Add bitmap_empty_from() and bitmap_full_from() to check whether all
> bits in a specified bitmap region are respectively clear or set.
> 
> Remove tests for empty intervals, as start >= end is a caller error.
> Keep exhaustive coverage of non-empty intervals.

It removes nothing from the tests. Please realize difference between
commit message and v6 vs v5 changelog.

> Suggested-by: Yury Norov <yury.norov@gmail.com>
> Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>
> ---
>  include/linux/bitmap.h | 39 ++++++++++++++++++
>  lib/test_bitmap.c      | 92 ++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 131 insertions(+)
> 
> diff --git a/include/linux/bitmap.h b/include/linux/bitmap.h
> index 08de1467367e..c1c1a7cdd7ce 100644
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
> @@ -576,6 +578,43 @@ void bitmap_clear(unsigned long *map, unsigned int start, unsigned int nbits)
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
> +	if (small_const_nbits(end) && start < end)
> +		return !(*map & GENMASK(end - 1, start));
> +
> +	return find_next_bit(map, end, start) >= end;
> +}

You lost 1-bit optimization, I guess?

Can you explain your choice of (start, end) vs (start, nbits) arguments?
The surrounding functions use start and nbits, and my 2022 patch does it
as well.

https://lore.kernel.org/all/20221028014834.572819-2-yury.norov@gmail.com/

In the following patch you add users that internally prefer nbits over
end, and those are the only users of the proposed API.

If you switch to nbits, you'll simplify the inline condition, I believe,
 to:

        if (small_const_nbits(start + nbits))

And it will switch to inline only if both start and nbits are compile
time variables, which is (probably) better for code generation.

Anyways, the proposed functions differ from the surrounding, so please
either explain that, or just align with the rest of the file.

Can you check the existing codebase against the new API? My clanker
found bitmap_test_range_all_{set,zero} in btrfs code,
bitmap_allocate_region() and bitmap_parse() candidates in the bitmap
subsystem, and more candidates in arch and drivers code.

I don't want you to fix every driver around, but please keep the core
API users consistent.

Thanks,
Yury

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
> +	if (small_const_nbits(end) && start < end)
> +		return (*map & GENMASK(end - 1, start)) ==
> +			GENMASK(end - 1, start);
> +
> +	return find_next_zero_bit(map, end, start) >= end;
> +}
> +
>  static __always_inline
>  void bitmap_shift_right(unsigned long *dst, const unsigned long *src,
>  			unsigned int shift, unsigned int nbits)
> diff --git a/lib/test_bitmap.c b/lib/test_bitmap.c
> index ba09d057f47f..2808fbbe53d2 100644
> --- a/lib/test_bitmap.c
> +++ b/lib/test_bitmap.c
> @@ -1570,6 +1570,97 @@ static void __init test_zero_nbits(void)
>  	ret = find_random_bit(NULL, 0);
>  }
>  
> +static void __init test_bitmap_empty_full_from(void)
> +{
> +	DECLARE_BITMAP(bmap, 300);
> +	unsigned int start, end, bit;
> +	bool expected_full, expected_empty;
> +
> +	bitmap_zero(bmap, 300);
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
> +	bitmap_zero(bmap, 300);
> +	bitmap_set(bmap, 0, 4);
> +	bitmap_set(bmap, 12, 20);
> +	expect_eq_uint(true, bitmap_empty_from(bmap, 4, 12));
> +	expect_eq_uint(false, bitmap_empty_from(bmap, 3, 12));
> +	expect_eq_uint(false, bitmap_empty_from(bmap, 4, 13));
> +
> +	bitmap_fill(bmap, 300);
> +	bitmap_clear(bmap, 4, 8);
> +	expect_eq_uint(false, bitmap_full_from(bmap, 4, 12));
> +	expect_eq_uint(true, bitmap_full_from(bmap, 0, 4));
> +	expect_eq_uint(true, bitmap_full_from(bmap, 12, 32));
> +
> +	bitmap_zero(bmap, 300);
> +	bitmap_set(bmap, 3, 17);
> +	bitmap_set(bmap, 60, 12);
> +	bitmap_set(bmap, 128, BITS_PER_LONG);
> +	bitmap_set(bmap, 255, 1);
> +	bitmap_set(bmap, 299, 1);
> +
> +	expect_eq_uint(true, bitmap_full_from(bmap, 3, 4));
> +	expect_eq_uint(false, bitmap_full_from(bmap, 2, 3));
> +	expect_eq_uint(true, bitmap_empty_from(bmap, 2, 3));
> +	expect_eq_uint(false, bitmap_empty_from(bmap, 3, 4));
> +
> +	/* Single-bit intervals beyond the first unsigned long */
> +	expect_eq_uint(true, bitmap_empty_from(bmap, 127, 128));
> +	expect_eq_uint(false, bitmap_empty_from(bmap, 128, 129));
> +	expect_eq_uint(false, bitmap_full_from(bmap, 127, 128));
> +	expect_eq_uint(true, bitmap_full_from(bmap, 128, 129));
> +	expect_eq_uint(true, bitmap_full_from(bmap, 255, 256));
> +	expect_eq_uint(false, bitmap_empty_from(bmap, 255, 256));
> +	expect_eq_uint(true, bitmap_full_from(bmap, 299, 300));
> +	expect_eq_uint(false, bitmap_empty_from(bmap, 299, 300));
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
> +	expect_eq_uint(true, bitmap_empty_from(bmap, 256, 299));
> +	expect_eq_uint(false, bitmap_empty_from(bmap, 256, 300));
> +
> +	for (start = 0; start < 300; start++) {
> +		for (end = start + 1; end <= 300; end++) {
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
> 2.98.0
