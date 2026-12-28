Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798460839;
	b=ze0XE3ndqeF2Vqf3Emxoh2PkX3JfVToEyyB6p2SE3O9aVlLz0oikQiHIFnfk2rfEDj8i
	 gwvevP56kxYcSBsNgw3k40tUKAUDjXtilvnQNL85So+x+/ZXvCUwWFqRHgMlvA6/GMXJv
	 RR0vTWh/Cs9wySG+eW9k8zZa1WJpl+pqVxiWd/Td1ZcWCmHD+Ycs1I1UKrHhih0eRoG+e
	 +jOS+BX8FpiiR0Uv+H/0riBy3+trfhtBWlg7LGyqzrOEtNwJRjBmwVbufvqK8EHYzjSCe
	 MuP9IL3spXrACeVnItcCrc6yxreAMMf4S+HS0wAm3wvilvMQNha6aWpXsW6xBlajYow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460839;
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
	bh=WnRLzfJte0PU7unL0C2n5Vxdcj2uF6uO8jTUaAUiJZM=;
	b=ily4HqgFTB4iqpPJbUxbaUyPTTp2B1u9yDPDBkzeoMDcypb7oJ49BeUVzUcRzyMbKHCh
	 a8OQbo/yRpjJrafHGAtAdBs9sQWBQBNJA02T5GjniKVuiChMLAXmbjaCiLBNyiNmL88N5
	 i4SyuqVpqwWRzNBY/idXQM4x8xbjXE0pwIpQWKMsGs6zToRrXKO3Tth7RHisiha2tBVUw
	 ggh+MDHVmTQVDaTDjCmVoItfKMOj2Leld65yrxNZf/htQiNfNrs3QsaJIB88lG7q3Na6b
	 r8ijl7nTRDjch5b5L6WicFRwh5ck1IsKyzx2O3QW6Ennna4KgSJZoupDb2iXTr0xbqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Zrw8XF4g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.50
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012050.outbound.protection.outlook.com [52.101.53.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D69FE606A685
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 12:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D69FE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Zrw8XF4g
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yLSa3ohMmKtQ4A6lggi8g4eHnY7L2ErfAX4+EBmfDqZjFA8eEVLxjeC8YHWzoIwPP9ltiGIU0BM76Xev6QqJB1hFzyujMYgO8oMSdJtul8vdN0ekFZQ3hyyfyUS2haLvNryzM1ZiSNYgITF2BOenNQINfZ2iFY8CevGqRp8zQOXYIZtRnbYj0BvXwtIEJaUQ6nu8RKLK5zPbvflfq16rZWjfrX5nY2HFZCYtrRUeyAOEpOpKx4rm1rlimvy4Dj1BQte30cJbqaDLoD6q1WJnAXgvpKIoe7isCBGBWCbbfOZrZejvImz0IINHcW5X9d/6YjS5+eRFTNjaO9H1e366RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WnRLzfJte0PU7unL0C2n5Vxdcj2uF6uO8jTUaAUiJZM=;
 b=jfbgg3syIIM4LRp7lBhddbP8wu0/fBnu8Uurvu/LXQNlGg2Ek+ZfuARxKC8X1MT/GyHUx+wQzG3uTfVo3mpyIbQLmfm7VkAin8hhpuHAcmG6COVB5Vah50c5osWPF9bssn7HUQ5q+3GAdkdE41rqFPauepMl9IlULLjQ0hx3PpVQ3nMnAytwYFr/Q6MlfGiLK3LdE7lad+t4u+gK+Jae4+qS0Y9s4u1tknMcuJ1lneE71svR2UDdBQzO3fB2WkSMtm+pOJhlvwKGlmWRtKpfFUcC5wkUbzhh8aEtkPQo/8wC/iAytlaM7YR+RDV/koMeSXxWnCZcIo/aX7I9IsalIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WnRLzfJte0PU7unL0C2n5Vxdcj2uF6uO8jTUaAUiJZM=;
 b=Zrw8XF4g2qkPDaJIyACg9Rij9tWonPQRTywgVPGnq2X9GFoHna3d3OaX5mCEvPYvV/E42blJm8bk/yQmN7sr5yfcGiVWuMD1gb/JVPp5V/iuoHiLyMn0dC7QLwyJ0pTqzAcgd4S42MdCjKuOTkirhVDQKexC2tms9/fVdBaNXOBu3a3Z7EqZ3J38Dkl8Cbl3i1J3cRvbQriJAs8pKhQ77hBorN/X3J9Hxk24L0fjGqDL1UIB7ThQ5YKLlN82jizqli1FPKI0yy5yNQoHgXid5mq7FgrajT4WDjLmwT/YE9ng2FwLdoKlqVB77b7/hMQ557CTDPnF0gc970YNF67u4A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by DS5PPF884E1ABEC.namprd12.prod.outlook.com (2603:10b6:f:fc00::658) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Mon, 28 Dec
 2026 12:27:14 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 12:27:13 +0000
Message-ID: <37b1ddb9-c33a-4f17-a025-2458e64b1dc3@nvidia.com>
Date: Mon, 28 Dec 2026 14:27:08 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 0/2] virtio_pci: Lock admin virtqueue info across
 driver bind and unbind
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: netdev@vger.kernel.org, jasowang@redhat.com, pabeni@redhat.com,
 virtualization@lists.linux.dev, parav@nvidia.com, yohadt@nvidia.com,
 xuanzhuo@linux.alibaba.com, eperezma@redhat.com, jgg@ziepe.ca,
 kevin.tian@intel.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 edumazet@google.com, gal@nvidia.com, tariqt@nvidia.com, jiri@nvidia.com,
 feliu@nvidia.com
References: <20261222153907.3967572-1-shshitrit@nvidia.com>
 <20261228071731-mutt-send-email-mst@kernel.org>
Content-Language: en-US
From: Shahar Shitrit <shshitrit@nvidia.com>
In-Reply-To: <20261228071731-mutt-send-email-mst@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0012.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::16) To BL0PR12MB5505.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL0PR12MB5505:EE_|DS5PPF884E1ABEC:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c8bf6e3-63da-43e4-7340-08df64dde6fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|261223233116899003|7416014|376014|23010399003|366016|22082099003|18002099003|261028144727099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|261102123227099003|4143699003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	FR6SnywiCuIjzBFu3NF1tiVfxKopWfdL50fqrLrLlaeb7r4aHOhmvlNdx4DCIpBot87kyWZSf1nwVb4FPvWRrafyJt4hQLb7q048XXO4r+3FHzaM0GzGGSZiypN21Z+i2tXiwZb+uzbT15i3Osg8FHjlc1qSwFIibQjidCIQZIy2a5DfFUh6pIbCn05tmGNmy+CWZjdIyhIvOuOM7Sl6ZVRDxBnPOl+ag5uThowrg/lw/Q6yHaz+ulO88pqDl+sNBHYF4U5y20hUJ/t253objMQTxRiLwdLPbY+vYrqRNVqOoimfSquzZYyUXxzXaDzVSmpqQY+rwTEfxE0CNm+aXOC4uwDjU4/kMaevaMXswWHAzWiFAA+jsEniawluFfBluCQPSPL7db7eONXdvjH7r1EyajYxa1mRSr9UMQVdhAXgX8zeO3THxBBQShVIzxVXQnho0XqnZopgMIAJXQuepb5l24YZ4xAgKL36XG1sj9g77daYAINWbapAU8oTx7nP6R1tKDAFw2Xf9QBXI7dlPIGPCclA0s2OivGZ4UW3ZyFu7fe0WMw0t5CkIoiXG+8B3l4i8YtrURnInVWEjEwKJEXL7OMibEwcvv6SaGBYGbYZzt5VdXXoaRvGv98gNJd6GgkoP0XD5sfpcuFdwyT64zjiTvloz84jrJMEX79MIUI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(261223233116899003)(7416014)(376014)(23010399003)(366016)(22082099003)(18002099003)(261028144727099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(261102123227099003)(4143699003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YUFrdDhnWnhpV3cxK29vTitTNjVMREZ6bFhjTzVwb2I4NXNrcjdOY2ljYkhT?=
 =?utf-8?B?WWxmWTM2bEZ0dnJndXl0WnUrcDhVTjlncnpRQzB2ZGZ6VFA4aWNqRyszYk1Z?=
 =?utf-8?B?K21RQkFxdUU3S1FTaytOWE5DVkFwdHUvR3BRYWFzSng5NThoVmYwOGxTYnpT?=
 =?utf-8?B?NmM1MXliRlVHSWdUTW9UZVNpbU9Hckx2ZjZ2SGlpRktFVlJWTTBCQkVVUzBk?=
 =?utf-8?B?cGt2c1h3QkpNMnN3cTMxcW5kYTNocjQyOUcyRVJCcXE3cGh3ODkwWHBIeElW?=
 =?utf-8?B?RU1rSXhWZWRDY1dna2lVUHFpOUoyMSthZDNFZEE0ellSdFhhQTM3Mm1VVHFr?=
 =?utf-8?B?TklmYk9VSTlvQW1TUXNjd2t2cUhUYmZQejVSL1pkNnlvMVNtN1NaMlBOUGVY?=
 =?utf-8?B?eGpSRFNkY0pZYlhPQS9rNEM2MEtVcmxPRzBvd0dCL0s3OUxsTzZEZ01WZHlQ?=
 =?utf-8?B?cnVPcCtUWW1mTHBBK21pc2dYVHJheXgwSE92SlZ4M016KzhFcGJqZmhKL0VL?=
 =?utf-8?B?b1FkZTR3aXhPUmhOdnRwOUdMSk93TllyQlJLTnRuREdmbWNxeFpyS05xRERZ?=
 =?utf-8?B?Mkd0UFc5S1BrZTVuM1JpemZ5Vy9kMng4VGZPNjM5dWdLa3hBWlk2L1R4blZE?=
 =?utf-8?B?N012MXFSVVVld1c1eVNNUDA5dVl5M3RMMVFyVVRnM1lKOXFxUmVaVjZrYTJj?=
 =?utf-8?B?WnJYZDhmTVpLdGdRYWlaeTJyM3ZpTlg4dC9IcTRZTnBBUmJWRC9WNWVsQ2tw?=
 =?utf-8?B?ellveDVZSUoxVVRybEJMa0xkVTNCQUxqZTNXUmxoVXpFditkcXdKeUVudFAr?=
 =?utf-8?B?aUxCQ3o2a3UzVDQ1WVFZMkkvcXNwOUhDM1Q2U3M0UWlMTkdpekExdW5CNFk3?=
 =?utf-8?B?cGJZaGVEUDBmSkVHSENKcUZrR0ZEQWZKM0dheWFnUWkxRVJJdjZHNWtyNmtB?=
 =?utf-8?B?a0JUNk1QRnVIZkR4VnJxcGYrYWxaMXZSQUVhQ2pCMm9wVDFCa1hPQXZCMXV2?=
 =?utf-8?B?VEJXWjdiYVhTSjgrdWwrZ3R6ZURISlE5aUVvQ2JmSElpVWxZcXlUZVRRTHdF?=
 =?utf-8?B?UDdscFhxMWZINW5PbDhxc3hML0ptTUN1RGRMUUVQTm5iK0lpYXJ3aXN6NHFN?=
 =?utf-8?B?ZFROa0RSV1NpRmdsempIelQ4SXNLamc2ZWR0RzBnSzIzWTlRTGhuNUhFN3pW?=
 =?utf-8?B?SUFjVXhVaEF0dTNIR0tmQ293OXV3TFlzYWFVR3Z5a0FZWjNHY1N3cXVyM295?=
 =?utf-8?B?c3BEMGpEaWFESnA4UWRheWhiekJhRkp2ckR5SkZ5UkJiOVBHNzRKVUI0U3pi?=
 =?utf-8?B?cDZYWnI0WmVRQ2FYRzJ4UmhtK1BDTm1rMExCZitDQklXVEVQODFadGhETnlJ?=
 =?utf-8?B?R2d0L1BCc2NMbWU1dTRLaU9sMUUrQ084Y25JY0FjSXhWNmorV3JrNzByc1N3?=
 =?utf-8?B?NlorWC96UUoxNWNtOWNpYWxJK1J1cU9tZWRvQkg2TDAvbnVqYVZEZjRLYUor?=
 =?utf-8?B?U0IyWmYvenRCVE1LYVdyZ20yOGNLTEtvVW5pZjBpWGdWNmx6cmlrTVA0dHE0?=
 =?utf-8?B?Um54aTJnaHBIaUtSZTZsWDJIdEdEQzZTTGM4d0dyYnl5cjlqNTI0dFJkRjR1?=
 =?utf-8?B?ZFV6OXh1RVpYMFlvSDZ4U01hUGI4Q3lWSjBpL0lkRnZwOWtpL01ZYjUyQks4?=
 =?utf-8?B?cmppc0dvYkxxMDhLRXFsRENLeFZRU2NFZUQyMkFRdW5WVUdJTzZSUXU4MTZR?=
 =?utf-8?B?UUlqSzNDbjNVcmtNL0lleFdSZ0d3NCtzb3FFUHh1OTJEN3o5dzV2SEN2cm5z?=
 =?utf-8?B?RXY3MktHcUpQU0ZyT2dUZDRXb1AvYnZDNTRsMVF2R2ZPa3ZoNnNBQTdvQTNR?=
 =?utf-8?B?cUNNbVp1Q3Z0ZmxKN1Nwak9RZENQVFFwUmpQa1I2NUhiZm1GVnFHUFdXOUFZ?=
 =?utf-8?B?RVZDSWxPdnVwdzFOVWZNMEt4emJsdHFmTWxWdWhoWkhlTHh0ZXp4Y3VYL21I?=
 =?utf-8?B?VkhtSzNUYWxaQ2VuRWZuaHBCK3d1NCtkZDRJMnhzZlB1Y2Z4L29WK0txY2dG?=
 =?utf-8?B?TU1JSm1zRG1LS2V3UFhXbVpuWUI0Tkg1MXlrajg3UDVDeHVKcjhCK2RKbXdt?=
 =?utf-8?B?U09DdlBoRUc3enA4VUJ6b2RkZ0hrVU84SEsyaGwrbzBjOXIxeGdvRnFLcUFq?=
 =?utf-8?B?RW1HTHFTaGV1MXpMRlFnbW9TaVNjYnV1ZGtKL2pmU3QvN0RoZmQyZDIzL2RR?=
 =?utf-8?B?aTVYVXFzbmFmb1lEMXNrOWxFU0tJNy9DVDVuT1I1eHdPZkxKd0V3ZmhCOTJY?=
 =?utf-8?B?TG1ZN29RREE4Qm90UUFuQS9nSkFQUDdnWkpJVjk3Vy9SRjAweDJ6dz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c8bf6e3-63da-43e4-7340-08df64dde6fb
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:27:13.8131
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3a/OXNWhdU2Y3fyyQW0NlT/O03VApsPwd0phqDJ19vNOU1wdqFluiozLHPS7BWF3sYQSclA5DQKcWTd25oyeKA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF884E1ABEC



On 28/12/2026 14:17, Michael S. Tsirkin wrote:
> On Tue, Dec 22, 2026 at 05:39:05PM +0200, Shahar Shitrit wrote:
>> This series fixes unprotected access to the admin virtqueue info while
>> a virtio type specific driver (e.g. virtio_net) binds to or unbinds
>> from the PF. It makes every access to admin_vq.info take the admin
>> virtqueue lock.
>>
>> The admin virtqueue belongs to virtio-pci, but it is set up and deleted
>> together with the other virtqueues when the type specific driver binds
>> or unbinds. The PF stays bound to virtio-pci meanwhile, so
>> virtio_vfio_pci can still send admin commands for its VFs.
>> Commit 4199107e3912 ("virtio_pci_modern: treat
>> vp_dev->admin_vq.info.vq pointer as static") assumed no VF exists in
>> that window, which is wrong.
>>
>> For example, unloading virtio_net from the PF and then stopping a VM
>> with a VF bound to virtio_vfio_pci sends an admin command to stop the
>> VF. It uses the freed admin virtqueue and crashes the host. With this
>> series the command fails with -EIO instead.
>>
>> Patch 1 fixes this use-after-free on unbind: clear admin_vq.info under
>> the admin virtqueue lock when the queue is deleted, and check it under
>> the lock before sending a command.
>>
>> Patch 2 fixes the remaining races with bind and unbind: take the lock
>> when setting up and cleaning up the queue, so a command can no longer
>> read admin_vq.info while it is written, or be left pending on a queue
>> that is about to be deleted.
>>
>> Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
>>
>> Shahar Shitrit (2):
>>   virtio_pci: Fix admin virtqueue use-after-free after driver unbind
>>   virtio_pci: Access the admin virtqueue only under its lock
> 
> Why is this "net" - looks like a virtio core patchset?

Right, this belongs in virtio core. Unloading virtio_net is the
reproducer, but the bug is in the virtio-pci admin virtqueue lifetime
and synchronization. I'll resend and drop the net designation.

> 
>>  drivers/virtio/virtio_pci_common.c | 20 +++++++++++++++++---
>>  drivers/virtio/virtio_pci_common.h |  2 +-
>>  drivers/virtio/virtio_pci_modern.c | 23 +++++++++++++----------
>>  3 files changed, 31 insertions(+), 14 deletions(-)
>>
>> -- 
>> 2.49.0
>>

