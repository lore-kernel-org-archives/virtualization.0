Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796661219;
	b=AZeEeWqYWm+qH1oX075iSMRfAIcSI9HYZjANJ0XLreIcl0xQ9JoddpB8N14a8su6cyIf
	 VcdH/5euoPQ+Y4Oo4wihf1mWR6phnQ45NDCxxWzOPuugk5FanoZT9s3BUzkSAu+iAo5G1
	 uZlqY4YP89wsMxUM673ZQFz+CBlZs4ZMTfOpEX5JPAoxxM3I2wGdRMbKpnejT14jQ2H/P
	 shjDUdnqVW76R5wY3r8LcQfzah06cEZdop/dobkwnXz6iLz/lkGu4iIKnQjWl7Q0A3ThI
	 Uxsw5cLC7BZJqky/s5uH++xXkS6/VwNoaAhN9pvPFFu33HT3DMGnb150xm2/9D+fhtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661219;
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
	bh=kCuH1yO7RYV8k7t1g5wa1KXIRlruwATh2zTJMw6+ulA=;
	b=e3kWFiEijzsLJ18fah5HzomA6bd+tWbn0WJM8TnkpGaJBo0/kKGPksrf7pY5sQKrDvg9
	 /T/TbN8Qa9Plxh+hj4eXXWZzR0AGOCEyCoBH8sA56u+29S3YaHC6Xs22Dmz7jouvmtOUZ
	 awo+MvDehgaFwMPDIRBvsOCrMUPrIc1BDEmYod159bjwdVChd/q92sg6LI3qgHcKuE2iS
	 HocCg8lCt3M9dzr+IKa+CY9oXDsp8uUIyPOq9IMr/ZIY4fLp7hHvkaPhKkc0P1HWl/WDv
	 3a2roLLLB+MiUHjpbsuhbfjYNOf1vjlwxWUmwaZCvXiY0o1KY1Q7r4hKkOpiCcQY3/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="YTBp+/Mv";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.70
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012070.outbound.protection.outlook.com [52.101.43.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0CF8606A337
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 16:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0CF8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YTBp+/Mv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LPvtC8WRDdn6rZ7y/CRWAa2Q4/3zYA8J3cMeM4x/LWYVvznJx2JHlB/QQ2KDd1SnFAib2wUFexh+oZdPM95x9Xuob9cODS9hx4HHf+Dfp0GaWCH5lCBxNN4WTFcC1jei/J1rSpMkz+lRRX2w6GyAVu64BRvTHEpQhQnvzfYpxVROMxifbfQ+qiGSfJu2Db+lt4A96HxjpAVDKBNjvGYnX+KBrr6KPc9Ew7DqKSfsZnNHV5Ls70qTKmnp5VLRzXsgnS8c/VqH6evjFe6mHKvY5EmVAMxVMuyJ8rWl+PFH6lkxD1C/Z7SXIVp71Lp/ivCveH+ilw+RylRYWjKjQFnozA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kCuH1yO7RYV8k7t1g5wa1KXIRlruwATh2zTJMw6+ulA=;
 b=T5QcME8OTteyR6XUJbLPghd7dVA0DsOLyrOLaeSf4Ao/ORaKONVJkmg0zAcLiIwBr8GEyyKxeATnk6k/QKknfSSvPYllIAqYFKSHHNtM6sLjbA4UNVAJCT5zu7JG1LI8A6283y5i+cx5qjIAm+twx5F1R+/VB3ueUfjV//LgprFYf2cQGZ3xl4CvroyR2K6S4izJustBeDfUoD7qy5l60q2nOsFRLk/iq87+Q9ENYnK3JNR6sfL7a33cVINoE87P+OEV8z4R39KR7LDfgn9aIJfXabO4jX16cstKtTJQwYUJglBhR5rr2XhuOGM2pRpUj95RUdbuHWR6gTK+/SW3Aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kCuH1yO7RYV8k7t1g5wa1KXIRlruwATh2zTJMw6+ulA=;
 b=YTBp+/MveghiX81pOIS+SDuhZTmQYEBRwhKeGE5bqYu57X+0u0ZpRXod2ZooCpxp4VEy0NBkhDDwi3VdDG7eABS+YfWNfpmYnnPzvyDBsJH4KgPJbo+N/U6dICwdBgpI90QQ3R70kqmFJCo61tQTOkLtrdjhmkbBoYkBKT+RHJ+U7II0gGyyU641SD5CKakHXnGESyOjyvVMeZUHxGoKKp5qJDJHmv6nVQNacbLWdfvCaqKJkFCyVoz3uApuK6JLKLbN52CllAK178RrEK9+b4Q5r/zHL4t7HvLcB1HkHFsZOxbuFuRddS3kUt6FAhsIJuUxp7kUdSt3DyfkpqKvVw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by SN7PR12MB7883.namprd12.prod.outlook.com (2603:10b6:806:32b::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 16:33:28 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:33:28 +0000
Date: Mon, 7 Dec 2026 11:33:26 -0500
From: Yury Norov <ynorov@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Alessio Maroni <alessiomaroni0@gmail.com>, yury.norov@gmail.com,
	akpm@linux-foundation.org, mst@redhat.com, jasowangio@gmail.com,
	eperezma@redhat.com, linux@rasmusvillemoes.dk,
	xuanzhuo@linux.alibaba.com, linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev
Subject: Re: [PATCH v2 0/2] bitmap: add bitmap_all_set()/bitmap_all_clear()
 and use in virtio-mem
Message-ID: <axbf1k5t_w6zf27Z@yury>
References: <20261206163641.430682-1-alessiomaroni0@gmail.com>
 <ca89c3fa-c42e-48e9-bed1-26fa7a235cbf@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca89c3fa-c42e-48e9-bed1-26fa7a235cbf@kernel.org>
X-ClientProxiedBy: BLAP220CA0024.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:208:32c::29) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|SN7PR12MB7883:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f550165-47ea-439e-f90c-08df547fd283
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|10070799003|376014|23010399003|366016|1800799024|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|261022075727099003|261021135927099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+0CwL/SUcvYvcKKHjMSZDmYEFsDmeVnmDjlEKL4YFEaQIalkMnbhf6PKamvL+IrM04nuZ146Xzq54qOP8BQ2PxpFpq26zE5GY3GH2GKKUhq2wPB7GgXpwOjSVZxNwryuUTMCbL50MnAVn0j7UukxE2cXLJIPkm3a6n2gn+yLcgivJ2/VbOCeTzNYOiFGIzGUzb8f8OLoT08MD4pM25bhM64WAJ8Ny66tsQU1ljheutpKrj3Uocgknu1lM4YllWZWfOzV93swct/CXvAqdsxmnk298ogKJtzsO5rXOdvViF4FcUihXYQv4oNHGC7gab+2aIRNrHXYFPYbXxXL4FKMT1I5wt9JVCk1EE/TCDZBjyP9T873M/rjXQQJ8skSfkjOEFse7BaPMo1+gaSthSMVR59tpLGAzBuboLUzrgrBioaYhmIEMCN8LB9KAcTs7OmK+1L2t8GHkWTvH7JWiPW+5fIcDw7B7n0/PxMNwvqf4xwOm0zQUhV1hYxV3cjTVKhGzJW9TLd0o3wp46JfTaZ7GfciqZnl3upU8D89gPXiinem0laeQwXJ/Efj7Ry9Ch74pSOpQ58a3LdzKc5uSAu0GO4NwnBikESFFu77Qf/KumN3FzgzzWuRbJRb/dHE+F/m3Lqx/YCrowNjeW/XwsiwIliocec6X1TyqOYwXzlmTGk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(10070799003)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261022075727099003)(261021135927099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?gL8iLmDRm/C5iTQqjrxn0eVC7OzC0KG6MugMXDlekAxaOF5YVpADDxWUERiO?=
 =?us-ascii?Q?NMw5kMhD/4aY5C9xza33P8zeLE2og2a+487EdPvFRpDh0j/etPeX8fDo9kZD?=
 =?us-ascii?Q?4R+EhyIjRcv7bINUVk6K26JnNA5cLjPoKAn5+4GBDT15BNqwrBnArC+NmoeB?=
 =?us-ascii?Q?kiJFtzKGA7wCFCZcQzSJl2L8J1/wJw7HPoUgAmhvlgUxgOU70VzCUFuH40JN?=
 =?us-ascii?Q?GPXpIHZy0j0W0uKZSURyucquur4ep+aSauBHQRsL/c+/G6kq2WQOfCvjTs+Y?=
 =?us-ascii?Q?1db/FJ/DQiBFmXEXT3YYhtPRjQ9LGFCPy8yg2oJ1HFRjBfwdjZmRKDvNfMTF?=
 =?us-ascii?Q?UXAePxt1tsUL+n0a+i72/as1QkQrc+doiOtfUxVfliSZWzacK8mUbj4PyFvr?=
 =?us-ascii?Q?Dis/lgmXGitC4N5QZzTm8k3ueaVI7fsXR0Ty7DoGyBUWjqV/kNF/E/CXBd6P?=
 =?us-ascii?Q?0PLGlzFXEJIUu3V1+sxG6KTqQLcmtuioqASUivd6Wc15LRBRcL1Wyjm0LJtp?=
 =?us-ascii?Q?yekSrenZ0j+f11d0abEjFKEG5qFLAvS79yBPGJMCceEtBHcAa4sZaaRK60j+?=
 =?us-ascii?Q?LjUgdQbY391zNTL4u4oSddpCIrbSx/yRRYWTKfbsw8bi6ItgOC1DvE5th+6T?=
 =?us-ascii?Q?Tglr+I5SpnJ9LAwXhgSJfeJ8FOgNu024MrEpODDoA7sQnIP+nhpTaz7KVQP3?=
 =?us-ascii?Q?dJ3kO3vAgoWrrQMVDHUXJBN3PjbguIXH8+7topeka+QgAqGc/CsCkidq9xeL?=
 =?us-ascii?Q?ghQvOL48exeqcX6plsZHR+gQfu/iAomxH1d65J5ainGMkjHAzJMjXV6w+W5f?=
 =?us-ascii?Q?dcuQupirrA+NalKHBZQNb5xLknbQ7WbMaTnW/ePwLD15SGEJC45sVQlYj83t?=
 =?us-ascii?Q?ktbQikx6WeNSeBoj0qCLUnLt8Rfyn6wWp/kAk4/E0ASJOT/gK8h3GDaeOXUP?=
 =?us-ascii?Q?SrAeGXlB9qtBXG85VpNzFf+q1DMfd+LkI2zvimpsZcDruSpqhfsAnRr3CGyL?=
 =?us-ascii?Q?9Byk5ULZzH2W97m/DrNBNasO98Lni2RBzX5Rf1oorWtJLHwbMR6vIZFjUrXh?=
 =?us-ascii?Q?GQZF1/lhDf0MfYwg6ltJu9Qxz8TSczPmM4s495peJjs1M32LvTz7a3ns6K0Q?=
 =?us-ascii?Q?NJ4BUj/XiD9rMGQWg2+WJvpsv7/bqrNI81EaqcmUY9jrKQfig53D07he5rEj?=
 =?us-ascii?Q?3OrnrMQn3MmvQ396xYn/RRc4QEWiZqWGPbKh1oTZUwgTJ5uKLRa6MxKpJ7Oe?=
 =?us-ascii?Q?AWXWByQ4kdCs1XRM2YAMcFux2w0nkDM8yBTJ6r3p1pWiy5xVy10R54Hs4HAW?=
 =?us-ascii?Q?Ohx/SLiVmknO89wAwnQEP5Kem60s3pz12CPfpi53ld1lW52PK+yIUXbKK+tS?=
 =?us-ascii?Q?uF1vVQWC0Her/Nwv32oK9TGni1beLrrnG256kYrckPdw5uI70g5bPWXeRJnB?=
 =?us-ascii?Q?QxpDVkdbgZV2edE0jhvhXE8iQduhV9og2gU84ate8m/TKl8bWEpi3sQvlY8M?=
 =?us-ascii?Q?SDgC6rdBFjvNkgIOK0HzOtFdYd2824JMukX0Vaao/kuQ5Qah1Qlp/f0uFgZN?=
 =?us-ascii?Q?ivQgcRrEABnDJU4JJ1HuyRZiNNJWvr6Jb9BpLpw8Hws9DXPZ9mixKMF82iFQ?=
 =?us-ascii?Q?YQJUbykA7KfiZIhA8C74vilX70Yy7jin8VgdevQsdz9zFjqu1cNbVOzw5t8L?=
 =?us-ascii?Q?oreXnICuA44Yp3A3d8tgCX+UGkHS5AtjYXWEEEp5NH/6+wL6KoK5WoBqkvq+?=
 =?us-ascii?Q?m+nCvk+iZC870OS8bjUU47+QFKV6OcUdPa8c85TqU1GgAKJjQE2B?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f550165-47ea-439e-f90c-08df547fd283
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:33:28.4619
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1SPJWSW0TYDfJd1eBJo1vcbkq+QBkdgfqlFwQ7uCmPoreNah6Fb68pcvAt5DTR1ydPlVjf1QxtNPwtSk+qogbA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7883

On Sun, Dec 06, 2026 at 06:08:24PM +0100, David Hildenbrand (Arm) wrote:
> On 12/6/26 17:36, Alessio Maroni wrote:
> > Add bitmap_all_set() and bitmap_all_clear() helpers to <linux/bitmap.h>,
> > with selftests in lib/test_bitmap.c, and refactor virtio-mem subblock
> > state checks to use them.
> 
> Hi,
> 
> Documentation/process/submitting-patches.rst
> 
> "
> Wait for a minimum of one week before resubmitting or pinging reviewers
> - possibly longer during busy times like merge windows.
> "

Nice pace. :) Less than 4 hours is the great candidate for ignore. 
