Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796137117;
	b=l19EdaxVWDMGZfmObEjqPjGeLV1Xs9YLC6rYqmre9He/XyTHBPTGuxtrT8Df1oXtSfgl
	 mWhLVFoucGK7lUInwtMO41RZITjY8SXseoJtbVIDAXC05bt+Kq5MfeX3LenVzvatkhfnZ
	 oqtkeop3v8hx0FqtQrK5Qe8TosSPFJbp98opXYXLxjL5ZrqR6E6fhogHU3kwy5R9pCOcJ
	 s2w4B7379IAVOIz+xGECgCLD4X1y8+dKtJjmFBB60hUConAoYuRGEvC4MNk/5pjfVFK7D
	 gL9acoaUZM2CkMQe86OuqxdgMnkeJfa+PheqYQRxFNg0yILWvR91+1IyFlyOW51IdTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137117;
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
	bh=YSCkjd3m5OQM0uqefUN8WcVj3vGgnjWi5dAuIwYywI8=;
	b=jut3X6p6smxnyJ2PYx89f7sze2fwGzrVtj66Yz8iaFovYHY0cVTiYS/yd+X6MigzFjdm
	 WQKnWP3lpZ8NRcXBG3g34vV94dX4NPVa7dQT4l4VJLrRcYvReunBTFzsxA/ZWQgQtq8KV
	 OW+T/OFmxQRn4EmQSqldaeLTdNZRDc0avvtAgzEmP3hHb21p0xvcCzN4UacWM7cti2oXE
	 vu3Rq79KaqyPHFg7iqbjwu8MXgcb+xqZpi8PX9imWjPh7yxfLTKzw3hMD9UrQGtLxakUZ
	 W7lMoV+ijSBqOcDYAkIPlHaGDC13J2xfrrBpPrOt7wNus/FPUc0/FBzEwS+Exsq1vJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RcVa1OON;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.46
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010046.outbound.protection.outlook.com [52.101.201.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B03606A689
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 14:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B03606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RcVa1OON
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cYkv3ERUTy/FBX7tF/7Qg11HfGdvtB3RvbRXKM80MoeUe+1po4hfzZAmDNmChLI4gdFq4lZQdKLqMt05q9f4N/ArO8Wd8qsFMoHPjXZYqvHUYVzipCdT21S6FpRBheT+uy7X5iTOb/Df3WIwSrFifdF5ktA14D49SfpajYnEL3AWv5FS3lUYf9fZrRwqlooJHtcii7xZyOW1YxOcBrb48lqSn1wjvjV3iYZDeisXssrlnJcVKksoDfRb9htgxdlzILJpSP/28yMpgsmaVJjgNJoa0YsvwhT/0JvK3xFXmc+ImqaYV6hkpWvKDGGsHSYm8tX+/rm7nAhG02Ks8lQ80w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YSCkjd3m5OQM0uqefUN8WcVj3vGgnjWi5dAuIwYywI8=;
 b=k0WVp7CbFzKzcWWrww9Wy0zq/2doLZX5q83RK2HxOEsLXXGVy0KuGpTR42HCBOCM5NUs4oU47L5N61UlRwfdQDvNiAUV3rNchfrJtS89g1Xv2UMbyiWA3TAuzR8eb0l+4PlOxfLMX+yfIgpW9d2sMGO7tD1WWHaYY6AvSqAx6uW0Q2yUrscnN0LAyM3PHKXR8ga8PsHhEwLwjJpvJ1Y9+TJfbRFqyQsE8+rVTw773yA69gswolJXZflwdhqp4tn7WWtk5RLhwlp7do5RSyZq1bo2Tm5pDqsfODIystCA2VLQF8jtj5Jl5SOkZfYjXhJpoXKY429pqYFAW3lVCgKwYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YSCkjd3m5OQM0uqefUN8WcVj3vGgnjWi5dAuIwYywI8=;
 b=RcVa1OONbPUc/YTmVrun2DKjQGdhX0PR1Zo32uuscoli5pegrRXQQ23D2sCyiKyYJmgs+foqcC7D7NM2q4XNmdkMZvrS/yRVHeLiPjUR2YPX4oofNQ2L4oOhog+sjcUDpMixuuo8t2pSSPrJzNHrH5tQpFdPmm1Bkf2j0tdKeO4Z4jiKDNdvU8ZpzMRO11pLdr895DHZ8st/GXoAVJGBt4679HnQW+BtLyTsvph3E3zRacMAp8E6yIWmCBYBQ1QGpPbA2W1VnUiFP1IKG1ic4WVp0HlQE8ElErXOxF1sKDiTfa2MW325zSgAAQ0ctbJFRnnkIGAqIo3tSWCaFZA8yw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by DS0PR12MB7948.namprd12.prod.outlook.com (2603:10b6:8:152::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:58:29 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 14:58:29 +0000
Message-ID: <ada20ae6-2613-49db-a7bc-3c76bc85009d@nvidia.com>
Date: Tue, 1 Dec 2026 16:58:23 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [net-next,v23,14/14] virtio_net: Add get ethtool flow rules ops
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, mst@redhat.com, jasowang@redhat.com,
 pabeni@redhat.com, virtualization@lists.linux.dev, parav@nvidia.com,
 yohadt@nvidia.com, xuanzhuo@linux.alibaba.com, eperezma@redhat.com,
 jgg@ziepe.ca, kevin.tian@intel.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 edumazet@google.com, danielj@nvidia.com
References: <20260831161109.2999926-15-shshitrit@nvidia.com>
 <178835475172.3394541.12012371134538467117@kernel.org>
Content-Language: en-US
From: Shahar Shitrit <shshitrit@nvidia.com>
In-Reply-To: <178835475172.3394541.12012371134538467117@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL2P290CA0022.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::6)
 To BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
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
X-MS-TrafficTypeDiagnostic: BL0PR12MB5505:EE_|DS0PR12MB7948:EE_
X-MS-Office365-Filtering-Correlation-Id: 45ec8005-618b-4c0c-d581-08df4fbb8f26
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|4143699003|18002099003|261009223027099003|3023799007|22082099003|56012099006|10067099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	Hjy5Y7DIx0e08o2sOHIYS+8YgX+Iq3v9qdwJ/eQel0wL/9d6f1gH5yueuVibvkPQN5icjUb6sN2XNlt5saGRvBb29UQLeJwtnrQ8c/I+UiwUPc1gT9Yydx9QzFqUTaIfPfMDFehCt7gnX/zRFJ4Vtu97WjMuWPGmsjzVbwOVOUek2EoQCvVV+ztJk/7QhU0ZemqCJMA9S13bLs1DljLD7vF422cSRJxSRXzfRzXJb2SRNqEoc3u9FzcZbSrokKT2Jget2g5ZyX/2QK7jh75dvX/Pd8Gd5SH8aFqcv4fPC+Zk891/wQ9tASDUqtKxjhZWoTyG+Uw1ppt28BH7uxro3R7WrvT3F2Dvr/kjZmQ2cf4eiYT+PpGrT+jLVyf4t/SWiBS00Xam8BIQkL0IN+0S9UcWCijK/5oVo2Fw1rXQ6nGl1VWcEm9cFpkPlioeVdmekWWVFdVk6IIoL7zEn8du7HpO2pt6Xt4sntgsMLiTMQEWMWBEfnk6HeE1sQ218AJ6D+UVpDoVCQPkOS7+C+3suwrZqHA4Ejzdhtb7QHr4dbuWkQJmUGreU4TFb67pXDHqH6RWXCwo9ecPmPGttb0436wiys1NdU7HHG4rLFIhIOvGzy8vDSeLtc82W6souU5Ca+NlrX/EyFDcfqg2wjrisYhOkpLtGa9G0+W/cuYmNBs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(4143699003)(18002099003)(261009223027099003)(3023799007)(22082099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SWRleGlpVnZrQzFBb1grSlJvWlQwTHFwS1cxRHBtNVV1MWtkNEx5VGlzbGxG?=
 =?utf-8?B?UW9pWUNDNk0yNklYUngxcHF1aW9iNTlaSGFOZ2hJZGRxd2xIOEJBUnUwOWt4?=
 =?utf-8?B?WHhlcFZVMnlHOG1SdHVpV3R6RFR2aEZMenFoaENrQXRuaHlZV0lyQmV2TVRZ?=
 =?utf-8?B?eXJZVmt3bEdYR1dkSVkzdm80R2FkRUVwWmo0Z3M1TGJGTkdIQktZS2JSWnJs?=
 =?utf-8?B?dGFQWjh1YjY4QzlBME9mTzBjcytJR2NKazlVVTFPVDZ5S0lZQ3FSVTJMaENv?=
 =?utf-8?B?RXBRdlV4Vk0wZTdnN0tLSWs2QVVkVnJaMmE5VW1xNE9uSExMWDlENTBOd3U3?=
 =?utf-8?B?TlR4S1g3OGg1dFVwMGQvdzhEWHU0V1h0QzZOT1ZzSGpUeFhNL3Z2UGRrYVhH?=
 =?utf-8?B?TzhpTnBNM0lpOEhWVk5jUmZ0Z2pHZk5qT2JnQkNVS3ZaQlRRUE1VRjJ5aWFT?=
 =?utf-8?B?UjdiVzlsZzkxUzBmc1dJdlI4ZnhwdVRrYWd0YXFXMy9NOG5uRmhRSVNxSlhy?=
 =?utf-8?B?OUlIbjYzbG9YNmZmblRNM1BIS2szZzRVZXdsYWtmeDR5bkdYbFQ2TExPSkpU?=
 =?utf-8?B?dzZqY05ZaTkyOE9IN2RIWFRod3BYV3dpdFhEWHlZY1RBOUd6MnFjKzROZDZu?=
 =?utf-8?B?QkdrWmFKSkVaZy9CaVZaeE8rN05BbDUyUnhJSjJpbmtlbEJYUmdJODRzMGgr?=
 =?utf-8?B?V05xWmdxNGRvWDdYVE9QQWdnYmM0MS9HelUxS3dCbEtsanZYbTg3d0x3eGQy?=
 =?utf-8?B?SElZRWNjZHkzbVo0Lzh5akJDQnR6VldLOFdDTXMxQ3B2WFZrNnlWS3MxSmhk?=
 =?utf-8?B?MFJXQUJhT01VeGNFVjlVeEhNZmlCTWE5V1FqRXVqazZUclNubXRVMmg2NEI0?=
 =?utf-8?B?WDNRRjg3Tkg2ZVRYSDZrSVhtaXZjeU8xZVgrSWxPNnQ4dTA0NXgwMVpHcW9C?=
 =?utf-8?B?T2tUbmZQNnJGUysyamJvcU4zNndDczUyOFZTZGQwdnErandSb044QU1BTjRz?=
 =?utf-8?B?N2pyK2tvcjd4K0RkbjhjUnAxN0FpbWZxaXFhMlhuVmdnZ1JlcDJYcDBYenZK?=
 =?utf-8?B?b3pRamZFR2xWSHh3bVV5RlVrcGx2T3JxZ0J1V2xSOUUxRzk0Qy91VWh6OE1C?=
 =?utf-8?B?dnZVMkZZQ1U3MlFvK0dvSFJtNFNidkp1d2pwc1FDRTM0bDFYV0dadlFsclRW?=
 =?utf-8?B?WUR3UU5zc2NxSkFjQmMvdGNPN25nVDQ5OGR4cDVnZ0hsdzNFZXByQlQwOWVs?=
 =?utf-8?B?STg2MmhzRnJvVVZvVVZIVTZlc0JmUDdJSzFGR2hmMm1mcWFsU1MwSXVJTUZV?=
 =?utf-8?B?T3FmVThhVG1tcXhBL2JUSVpFV2FZbDVBT1BuS2JTV1hadm9VK1JHU2JLUWYw?=
 =?utf-8?B?bWp6ckt2a2crYStyeHh6VitYVGFVb1lrcW5lRERmWHB4MUphQjU2NzQvcklW?=
 =?utf-8?B?UWZMQ0lWZ1BEMnRYTWphWnNra0x6SXVvUEdtTVBxdlF3SG9XWEJDbFBXNjU0?=
 =?utf-8?B?VTFselRSa1RhcldnUGpwQW51UU1BYkM3YTQvdVdxcXExbngvektZekFDL0NK?=
 =?utf-8?B?Y2VtWThKSHFhZHdIK2pheWlxQzVibnREVktJWEJiSWJCVXJWeThMNnhIZDBv?=
 =?utf-8?B?bXVKTnFQWGd2a0JVdG9rZFI4dDJ5N0dPbkpDbk1pQnNtOG1Ia3AxV2xTb3Q5?=
 =?utf-8?B?aWhXa3JhZTJScXZrenZEMTJsWmJTVWFwT1dMOHJSbW81RWloSGUydC9DeCtU?=
 =?utf-8?B?RDRZdmd2Ujk0eGFWZkdFN085RTdCS2xFcWtUUGphYTdmSjEvVDlTNlZIdXM2?=
 =?utf-8?B?UUJHb0xjVC8vYkREbm9wQUxCR3ZNcUYvUnBDS1NMOEM3ZmpwUEJtWGdmOW1I?=
 =?utf-8?B?Q3dNR2NYeFJqc0FYUlZLU054R3dLdjhFMys3R0kwaGJ0UTZESjY2c1ZLSDVp?=
 =?utf-8?B?YkNFaWF2a2JwMEZGUEhPaTdaaHk5NnJ2emM4c3l3WnJrZkdUZzhFZ0swS0p4?=
 =?utf-8?B?WXl0RTEvRnZObHlnRXBQaGNjVjlnK0M5b1Uxc0QvVFBzMDE2VjZzUUIvNFE0?=
 =?utf-8?B?eWQwdDZZSmJ1YzBGTmk2ejNiNjBqc1I2U20zTWFlalNXVkJ3VHdiaE94R0xt?=
 =?utf-8?B?aCs5SnE1SmdUOE5GWjA0Zm1ycWhvQld5bTV3NnZWRStTWU5RVkhVSHF2ZnVk?=
 =?utf-8?B?bTdmV0paWXFZc0ZWOXBRYVMyakdZekV6bzlwWkJEQ1pwNFg1Q3lVakJKeWpI?=
 =?utf-8?B?SjNxeHlxZlRyVnNPa1BROTNHVnFrOXV1ZW1GZENBZWtlL3VuYzFjUnJOM04z?=
 =?utf-8?B?dVhwMERWb3ZxQklyRmVuWC9WWGhFRHFvU1FkS0dRbkJkZjJ4S0R2QT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 45ec8005-618b-4c0c-d581-08df4fbb8f26
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:58:29.0179
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aUCbIrr9ebbWVpkxjQzvSNaxwqJXa9pPBW9j4WlOLmSA/KEEeNTPx5CmdaCKhv1r4k2JA6gqTy9fbvw9uZqgVg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7948



On 02/09/2026 16:12, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider:
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> - [Medium] The two new getters report the UAPI-documented "size of the
>   rule table" (struct ethtool_rxnfc::data) with two contradictory values.
> 
> --
> 
> virtio_net: Add get ethtool flow rules ops
> 
> This adds a get_rxnfc ethtool op to virtio_net handling
> ETHTOOL_GRXCLSRLCNT, ETHTOOL_GRXCLSRULE and ETHTOOL_GRXCLSRLALL, so
> userspace can query the rule count, a single rule, and the list of rule
> locations.
> 
>> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
>> index a1e042f356f5e..911a5142605bd 100644
>> --- a/drivers/net/virtio_net.c
>> +++ b/drivers/net/virtio_net.c
>> @@ -6575,6 +6575,60 @@ static int virtnet_ethtool_flow_remove(struct virtnet_ff *ff, int location)
>>  	return err;
>>  }
>>  
>> +static int virtnet_ethtool_get_flow_count(struct virtnet_ff *ff,
>> +					  struct ethtool_rxnfc *info)
>> +{
>> +	if (!ff->ff_supported)
>> +		return -EOPNOTSUPP;
>> +
>> +	info->rule_cnt = ff->ethtool.num_rules;
>> +	info->data = min(le32_to_cpu(ff->ff_caps->rules_limit),
>> +			 le32_to_cpu(ff->ff_caps->rules_per_group_limit)) |
>> +		     RX_CLS_LOC_SPECIAL;
>> +
>> +	return 0;
>> +}
>> +
> 
> [ ... ]
> 
>> +static int
>> +virtnet_ethtool_get_all_flows(struct virtnet_ff *ff,
>> +			      struct ethtool_rxnfc *info, u32 *rule_locs)
>> +{
>> +	struct virtnet_ethtool_rule *eth_rule;
>> +	unsigned long i = 0;
>> +	int idx = 0;
>> +
>> +	if (!ff->ff_supported)
>> +		return -EOPNOTSUPP;
>> +
>> +	xa_for_each(&ff->ethtool.rules, i, eth_rule) {
>> +		if (idx == info->rule_cnt)
>> +			return -EMSGSIZE;
>> +		rule_locs[idx++] = i;
>> +	}
>> +
>> +	info->data = le32_to_cpu(ff->ff_caps->rules_limit);
> 
> [Severity: Medium]
> Should these two handlers report the same value in info->data?
> 
> include/uapi/linux/ethtool.h documents the field the same way for both
> commands:
> 
>  * For %ETHTOOL_GRXCLSRLCNT, ... If @data is non-zero on return then it is the
>  * size of the rule table, plus the flag %RX_CLS_LOC_SPECIAL ...
>  * For %ETHTOOL_GRXCLSRLALL, ... On return, @data is the size of the rule table
> 
> virtnet_ethtool_get_flow_count() reports:
> 
> 	info->data = min(le32_to_cpu(ff->ff_caps->rules_limit),
> 			 le32_to_cpu(ff->ff_caps->rules_per_group_limit)) |
> 		     RX_CLS_LOC_SPECIAL;
> 
> while virtnet_ethtool_get_all_flows() reports the unclamped
> ff_caps->rules_limit.  On a device that advertises
> rules_per_group_limit < rules_limit these two answers differ for the same
> table.
> 
> Since every ethtool rule goes into one group (VIRTNET_FF_MAX_GROUPS is 1
> and insert_rule() hardcodes the group), isn't the usable capacity
> min(rules_limit, rules_per_group_limit)?
> 
> 	ff_rule->group_id = cpu_to_le32(VIRTNET_FF_ETHTOOL_GROUP_PRIORITY);
> 
> If so, does ETHTOOL_GRXCLSRLALL overstate the table size here, so that
> inserts past rules_per_group_limit get refused by the device?
> 
> There is a related question about the location space itself.
> virtnet_ethtool_flow_insert() allocates locations from the unclamped
> limit:
> 
> 	err = xa_alloc(&ff->ethtool.rules, &fs->location, eth_rule,
> 		       XA_LIMIT(0, le32_to_cpu(ff->ff_caps->rules_limit) - 1),
> 		       GFP_KERNEL);
> 
> so locations handed back in fs.location, and then reported in
> rule_locs[] by virtnet_ethtool_get_all_flows(), can exceed the table size
> now advertised by ETHTOOL_GRXCLSRLCNT.  Should all three sites use the
> same limit?
> 
>> +	info->rule_cnt = idx;
>> +
>> +	return 0;
>> +}
>> +

Will fix by adding virtnet_ff_rules_limit(), which returns
min(rules_limit, rules_per_group_limit), and used it in xa_alloc(),
GRXCLSRLCNT and GRXCLSRLALL, so all three agree.
> 
> [ ... ]
> 

