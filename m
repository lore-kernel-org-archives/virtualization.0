Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796136067;
	b=H/YnfqzGK1uLqZ+6WqQxpMOQDp5b/7WvZVYHOgyMt1M3S6XMx1gKPYFg1/Qqi3aOSLS8
	 t864K2c6vT+bmken81jVTYEx35ehNX3gWkInM8WNVnuXAv3w4mUXdLc4eBSflinuDDiBx
	 ETrO3ohPOAbJKBJj6ui7tnXUeXgCM+IAZPuU8QIsUhiBODMkhbQkYs7rsx4SkC0hKbf3m
	 vo0A/uTq8aIlsSCVMqruHKz0gvQea9YIWdeIKQlozcNYF2zQZgcW6eKEKxGviMkrwOKTA
	 S1lFGHFWGlqkRMsR3zTOV7DI+fT+ObCKI9qyRQKAVosWhhGe0cGDZYFx41Ms3HHPQpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136067;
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
	bh=6AgWP71GVC0FO01dNAYBt2jbY+7VRwHtvThbYXACT3s=;
	b=HCS9LfAyngzIrgMFzN3lXHO57hFTvVWf44hZxbR2xX3ShkQvolnAynv9nAWNci2CGfoJ
	 igDsBKX/0SIDojmDYrchYNfjNUoLIOYPRv5xHTqrwbw+2mxwZLfwaIDqN9qPg4/Dg9SxL
	 f4O2wb6DXNnI8Acps7zBWU7OaEmsVxQb7ii78SUqgE/CxalujjUeIf2cuvXnOU5YD8NGm
	 jTgTXhoeSVsDl/oY1HW9zf2gDF+/Gq3DXknCr5w6CfKqd2D++nB/ZdIDtIkrQsCT7w+70
	 gg3HhYdpK4BwTfi9Yh/P+L2BvQqxfcgI8kbSoDx/zOpieJ23awGzbb6K4GItDYEGMag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=M3m2G8Ij;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.4
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012004.outbound.protection.outlook.com [40.107.200.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03100606A322
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 14:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03100606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=M3m2G8Ij
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CXini+ShdFzZWRVBdclthEqmXmXJvVb9XayGTcQu7XbXpaq5TWr3jahmsLgr9TgTYg/6vhKOscx+W/fgFS6MRDJqvK1asaKHUZi6lN6G+AQPlIpIs8fo+i6FGDJvXnmbWwu5A41oTyYS1coh1LQwNj3uECISv/KXqygALVMiNx6nmsJwkRodihkly8Mq54ya7Sdmk4P5L+XYyzXy2zCabzSG6GCvzq4Hs4/SJ5anzj5BvqIk5/I7e/mXdDBASsvkelvoDiWrpA6ixZptfbny/mGzHCzjG1YH+WEgvUEn97WikqNqiauawQB4SnU10Bui3yL13TWzRtkxVHmbnzy/oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6AgWP71GVC0FO01dNAYBt2jbY+7VRwHtvThbYXACT3s=;
 b=G0tITFjzF+KrBCzZiopoEY9ARKCYwvZ8lh2H/COpUV0AW1xqvalxG+FEIBPIw8kpBrQ7teL6CMD0xNk+JtKSAeA58G22GiU63Ljd3t/M0yd3ZSSfAzu771rLsXDLywrqS3xUr3rblK6Jd+s80CHK8Bekxnl48JobTEBn0JqUXjU93UtJpWeo3BhYONglGVAQQjSV14rCDcbg7WNzF+AwkoIOkuVTb/PGlCUhtLFo5VjTm6/XPiH2VqdJBwOlXS6/1E6XCIaDK+rop27mL+zxfR5zsIuq4p9vy7OTlf/CnPoPDTir1iai3/LLj9XKwO3ZBXubCcnjRMch/Ey8hS0Qhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6AgWP71GVC0FO01dNAYBt2jbY+7VRwHtvThbYXACT3s=;
 b=M3m2G8IjTFRgsB/ZPzszTqvJ2+tGwKb6NmALCiFGOz6dCBDEcFKgc6LcP/HGDeUYcHY3HheGwsC1Z5J862M6JRGtwC4QznVZ349uIkxq63amqTATDb91Ry2KQbWpkiwV8zJQRWbEt9Il3pAySZuOmswn7t8ISeU268GSQkQfIGNCqBwCmD9GzEaFl6Kx2/hyX8NmqnjJXITIBHUNdJX/IATiUAM2DZMyYh/z8DNz10hzNiXgJ5AObVSueae7KgUoM+K3c2/m9smpm9fe5QL9bzlY0UlzO4wV4j+cejVRdfU11E3bQdNWEySXWPcuOvYR/I2/VjHjY9WbGxaT1ybCEQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by CY3PR12MB9704.namprd12.prod.outlook.com (2603:10b6:930:102::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 14:40:56 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 14:40:56 +0000
Message-ID: <cf2bf097-363d-40a3-b29a-1bab252258da@nvidia.com>
Date: Tue, 1 Dec 2026 16:40:51 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [net-next,v23,07/14] virtio_net: Create a FF group for ethtool
 steering
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, mst@redhat.com, jasowang@redhat.com,
 pabeni@redhat.com, virtualization@lists.linux.dev, parav@nvidia.com,
 yohadt@nvidia.com, xuanzhuo@linux.alibaba.com, eperezma@redhat.com,
 jgg@ziepe.ca, kevin.tian@intel.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 edumazet@google.com, danielj@nvidia.com
References: <20260831161109.2999926-8-shshitrit@nvidia.com>
 <178835474446.3394541.12292421422984466705@kernel.org>
Content-Language: en-US
From: Shahar Shitrit <shshitrit@nvidia.com>
In-Reply-To: <178835474446.3394541.12292421422984466705@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0007.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:9::7)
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
X-MS-TrafficTypeDiagnostic: BL0PR12MB5505:EE_|CY3PR12MB9704:EE_
X-MS-Office365-Filtering-Correlation-Id: f2121900-19de-4c7f-709c-08df4fb91bc9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|1800799024|23010399003|4143699003|11063799006|261009223027099003|22082099003|18002099003|3023799007|56012099006|261028144727099003|261021135927099003|261021121427099003|10067099003|261022105027099003|261026140227099003|261102123227099003|261026121527099003|261022113327099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	P+en0fVcU4t1ScTDT6+HzCxbGOl+YYpdilYRKOWnS4lrqzwYqqf83jUAKPERFiExaBWVDVRjmqHyuQbtBWgw2WqzujzuxDb3UvaA32cEXl7OVUrX2ZJ5l+2RSUGw1cw7B2pW5BYoXTz/Y7men4Gog5eW4xjmKiIPyX8IAXREZu1BoX8yXYYaaV/d7avtW8xRzuZ1LXk6WkyH6VYqKdS483OKNWnUiAekBZ+XJhoqRZDPLDf4psNNRXaWFW+FoWDje9GA2aHG4nIi16tLoQBh2kLrhBnLcqj/EKjTbBcaEN0LQVrH30eej37OS5KgqMSIYqFxo8/saDOCKU1q6HrF/8045btFqrUYS5XcYV3mOMjuk3DeTF4EMJbKNlUXKOzPtE3Jr05h40zNL0Oaz6gAAQwTaru7s5uZ5qlUpTwOWYYSpLZ3+lSIFjRAF6wRO1LDKhnBDIPKYCA97t8pcbx5NvcItoklkZorSRkLH4VE5hTS/N8wzu9T5Z/rYGo8nu2Sy4Su0Jpr0HZA9xkZxF+QdSq928ueAMtFgX5Klud8win9QQA8sjlIvjmJAveVYGCoJeHJksn0Kq9n05jYLVykOWvSvDF6FVg9NuXrK7rBtIhgNwEF1XIIb/vgPES/NV6g18kE5/YIEhOevG+Ck1i/u2S7ulXlu4pFIO4aW5tW600=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(1800799024)(23010399003)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(56012099006)(261028144727099003)(261021135927099003)(261021121427099003)(10067099003)(261022105027099003)(261026140227099003)(261102123227099003)(261026121527099003)(261022113327099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZCs3OGEvTkFLTXpIdUVYTEMrZzNLbUl4YmM1WURMdE1KQmd6ZEd2QndHSVZZ?=
 =?utf-8?B?dUMwc1lBQmt4cTA0M1VndFdpVGYrdDB5dXRiM0E3T1JweTc3c0dWRElFMWpw?=
 =?utf-8?B?aUdyZEhvL3VWZmNZVFlBVThZcGY2b3dUR0tmM0l3eWc1dWFSd1dDVm1BekE4?=
 =?utf-8?B?K3JWZXJTS3VRVUcveWpYS0VKYTM1MllQank4aVczSldCaU5kaU5ISU5NRWpJ?=
 =?utf-8?B?N0ptOWFvcFhzL3BQVHRnNXBFQkk5NEV4alM5aFozMWxLWFozZWpLTnBUeUFR?=
 =?utf-8?B?aVpkZGVyVWtJUzNjSFFiZ0diSFo2TGkreFVXV2pOblIwMUozT0dGMFpSc0dS?=
 =?utf-8?B?bG4zQzRpUi95MlExS3ByUnJ2Rk56bnZqeVJzTjVGVzBqTlA0VzBGNHFMREp4?=
 =?utf-8?B?QzJHeEpCWTFMbUgwMEw2MmVSU0IwbGtyOGczaEhpR2tLYkd3V3pKZ1ZFT0NB?=
 =?utf-8?B?bG5KbmxNQkQvb0VXRTk4UzdoTDcyMnM1NnR6MFZEN3puN2kyekcwblJOTERM?=
 =?utf-8?B?ZTFJVlMrSDFheG1zcEYwbDkzZGhpT0FpdWdRWHU1OFQvSk96VStlemViQW45?=
 =?utf-8?B?N25hY1V5NnJmQk1CZ0pHdFI1ak1DZlhBV1QyN1dKc3JLRGd2Wk9mc2VmQ1d5?=
 =?utf-8?B?TzQzWi91NmlnTkVJQ1Mycit2aVgwVExTWldRa3FXZVcxN3NiUjZycXFXVFAx?=
 =?utf-8?B?YVp3NGRzdEw5YUZOdmNwMjd6QkNPUm1uOGFSS29mSTZsb1FURW0wSkIvN1V3?=
 =?utf-8?B?K0tobXAxYVhvWGlTaUFqTWdWVlJteWFLb0I0RzNBZDZPajUyOG0zbWFkUlRT?=
 =?utf-8?B?RlhDM25jYVowWko5Q0dZbXJ3OFU1T3ZrbjdzdmxRNmF4RzQ0Q3VyV2twWUJI?=
 =?utf-8?B?bE1QSlZrZWNvMnhHajU0TngzMk5sTzMxMWlTb09CNGo2Wlo0ZDc0T2U5eGE2?=
 =?utf-8?B?WUtQUjh6N001SVFjYU1DeG1zcXRTNHo2TTZlVjlhcWlRWmVWUjZsZjVsTEhB?=
 =?utf-8?B?SHhwQmdsS3BDN0hyWGhFcWlud1NyM00wN2dxRDAxTUZXWEpjRG11SWZ1VkJP?=
 =?utf-8?B?WGxyS2tlMjdTNDR2WlBta05NMCtzdmVkelNQVXoxT0NucEg3L2pmTC9OSHlZ?=
 =?utf-8?B?YzVxdW1DSE00cW5sb1FucWtDbmxRQ0IyME1XeklYcFRiaVhjd3JiS1k1RUJV?=
 =?utf-8?B?ejRrTDhXL3RtZ3pzV0E5ZGZSNHkxMEVEQ1V5L2ppb1dMSXRHNkVQbkI5c2FM?=
 =?utf-8?B?RVhIdHA1bEdRd2xPZk81djl0K2JHeXBjZEpZRERtUkNDY1pDS0RhVVl0T1Fr?=
 =?utf-8?B?RHBLaUk2dWIvckxwRzdCWHRaUlVoWEkxUElMUm5QZHhhanV6d2VHcHlqTFhy?=
 =?utf-8?B?R0NuRjM4SXhwaHhVRzVBd1pTdUhwbXlKN1llMFYxY0FrNFg2MHZuVEZQOHk0?=
 =?utf-8?B?ay9HMnE2bGh1QWN5Q3ROdmh5Sm0zV2l6VlVvcC8rVE1aOWRpRExKMWQ2RnRN?=
 =?utf-8?B?NGliRHZXVUhzSExaMGxWbE44UkVTZWIxbVAwZ2daTjNlQlhHUXROUnVMMWx5?=
 =?utf-8?B?YWMzKzB2K3psY0JkdlNRQW5FQ1doc0RFNktlUlpHd1pSU1o3Y0c4MllPVnNC?=
 =?utf-8?B?VWVxUW1ZR2R4QlFKS2FkcUNXc2c4SlUwMVBXam53L1BzRnIvWVh5RzRXTEpB?=
 =?utf-8?B?alRDZTA2OVVjcXVxS3kzNGFhUkNSMEFPRzlCbVhRZ3oxSGNQMHVuNWZ6K1Z4?=
 =?utf-8?B?cU9XMDFiOVhrbFNrUHY1RUc2VDJjN3B1WmVWM1E0MlpyeERVOUpzUmhrWEhp?=
 =?utf-8?B?Nm5jL3ZUanNVejE4OTdONGY3SHVsRm8wMTFkejZ2Y0RQNkxmVzZuWVV1ajBN?=
 =?utf-8?B?eWRKWVFEUEVvY0FIRnRjMGszRnU1NGFJT1NkRW9jc1E3dWZVMTVkV1h4YUE0?=
 =?utf-8?B?SWt2UWVLSUtrR1JtMnlDUk1IN0h0bnZmMHZOSEJGaWt5blFxZlNhc2xMYitE?=
 =?utf-8?B?LzAySTlmS3FaZEw1WHpjN21vTFhKRklObE9YN25tRWJGUUE1WGd3SXk5SkNF?=
 =?utf-8?B?bG0wWXI4cnp4VElrMXFpcGpiZWZMYUVmaGo3UWh5bHJVemM4SGdmRkxaeTlV?=
 =?utf-8?B?NXVIaG5YMHhLTC95L05oSlBLWGZWSFdTMGhVNGk2bUdSSzdkbXU0WWhCS2lu?=
 =?utf-8?B?KzY1clNYd201UXR0RzQyU1JPOFZNN2VBUWlBdktlajkvYXBXRWl0eWFqU0dh?=
 =?utf-8?B?WFAzcnNCa2pEWU8xTjU1RUpnaUtKNDlBSzcxcDh2Y0NaTGZueDhoRDhESGJk?=
 =?utf-8?B?cm9sK1RhRFp6UmVaU0pKbUhqVVF0eFc2NUVIdzFId2xqUXplN2YrZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2121900-19de-4c7f-709c-08df4fb91bc9
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:40:56.6199
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vpI/TK3fpArbePFyQ9wL94HufHw7jwLjwaLS3Ad0AWvY0Xx9Jz4CEocuWfGidjp7GRrSbieqikDrWq9pGlNZrg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9704



On 02/09/2026 16:12, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider:
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> - [Medium] virtnet_ff_cleanup() (drivers/net/virtio_net.c:5945-5962)
>   issues the new…
> 
> --
> 
> virtio_net: Create a FF group for ethtool steering
> 
> This adds a single flow filter group object, created during
> virtnet_ff_init() with a hard-coded object ID, and destroyed in
> virtnet_ff_cleanup().  A new uapi struct and object type define the
> group payload.
> 
>> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
>> index 4f78b881e493b..294cfd70662d3 100644
>> --- a/drivers/net/virtio_net.c
>> +++ b/drivers/net/virtio_net.c
> 
> [ ... ]
> 
>> @@ -5897,6 +5907,19 @@ static int virtnet_ff_init(struct virtnet_ff *ff, struct virtio_device *vdev)
>>  	if (err)
>>  		goto err_ff_action;
>>  
>> +	ethtool_group.group_priority = cpu_to_le16(VIRTNET_FF_ETHTOOL_GROUP_PRIORITY);
>> +
>> +	/* Use priority for the object ID. */
>> +	err = virtio_admin_obj_create(vdev,
>> +				      VIRTIO_NET_RESOURCE_OBJ_FF_GROUP,
>> +				      VIRTNET_FF_ETHTOOL_GROUP_PRIORITY,
>> +				      VIRTIO_ADMIN_GROUP_TYPE_SELF,
>> +				      0,
>> +				      &ethtool_group,
>> +				      sizeof(ethtool_group));
>> +	if (err)
>> +		goto err_ff_action;
>> +
>>  	ff->vdev = vdev;
>>  	ff->ff_supported = true;
>>  
>> @@ -5921,9 +5944,18 @@ static int virtnet_ff_init(struct virtnet_ff *ff, struct virtio_device *vdev)
>>  
>>  static void virtnet_ff_cleanup(struct virtnet_ff *ff)
>>  {
>> +	int err;
>> +
>>  	if (!ff->ff_supported)
>>  		return;
>>  
>> +	err = virtio_admin_obj_destroy(ff->vdev,
>> +				       VIRTIO_NET_RESOURCE_OBJ_FF_GROUP,
>> +				       VIRTNET_FF_ETHTOOL_GROUP_PRIORITY,
>> +				       VIRTIO_ADMIN_GROUP_TYPE_SELF,
>> +				       0);
>> +	WARN_ON_ONCE(err);
>> +
>>  	kfree(ff->ff_actions);
>>  	kfree(ff->ff_mask);
>>  	kfree(ff->ff_caps);
> 
> [Severity: Medium]
> 
> Is WARN_ON_ONCE() the right reporting mechanism for this error, given that
> err here is not a kernel invariant?  Looking at virtio_admin_obj_destroy()
> in drivers/virtio/virtio_admin_commands.c, err comes from either an
> allocation failure or the device-supplied admin command status:
> 
> 	data = kzalloc_obj(*data);
> 	if (!data)
> 		return -ENOMEM;
> 	...
> 	err = vdev->config->admin_cmd_exec(vdev, &cmd);
> 	kfree(data);
> 
> 	return err;
> 
> virtnet_ff_cleanup() runs from virtnet_remove(), from the virtnet_probe()
> error path, and from virtnet_freeze_down() on suspend.  An already reset or
> NEEDS_RESET device, a surprise removal, or a misbehaving backend would then
> produce a warning splat on an ordinary teardown path, and a guest panic when
> panic_on_warn is set.  Would a rate-limited netdev_warn() or dev_warn()
> convey the same information here?
> 
> The second part of the question is what happens to the device-side object
> when the destroy does fail.  The error is discarded and the driver then
> unconditionally does:
> 
> 	kfree(ff->ff_actions);
> 	kfree(ff->ff_mask);
> 	kfree(ff->ff_caps);
> 	ff->ff_supported = false;
> 
> so no record of the group object is kept, while the device may still hold
> it.  Since virtnet_ff_init() always re-creates the same hard-coded ID:
> 
> 	err = virtio_admin_obj_create(vdev,
> 				      VIRTIO_NET_RESOURCE_OBJ_FF_GROUP,
> 				      VIRTNET_FF_ETHTOOL_GROUP_PRIORITY,
> 				      ...);
> 	if (err)
> 		goto err_ff_action;
> 
> can a group object left behind by a failed destroy make the next create of
> that same ID fail, and thereby turn an ignorable teardown error into a
> probe or resume failure on re-bind?  There is no retry, no alternate ID, and
> no state retained that would allow either.
> 
> Note that this depends on whether a device reset already releases admin
> resource objects, which is not something that can be determined from the
> tree.  Would it be worth documenting that expectation alongside the destroy
> call?
> 
> This code is unchanged at the end of the series.

WARN_ON_ONCE() was requested by MST during review. A failed destroy
means the driver and device disagree about the object's state, which is
what we want to flag. A reset follows teardown, which discards
device-side state, so a leftover object shouldn't affect the next probe.
> 

