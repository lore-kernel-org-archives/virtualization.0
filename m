Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797332592;
	b=ikcb2gfBGxTmipnvkfDfUQ1eM2UKQv7lpfxY3U/e0e+IaW54El/PDKhvFtVV9tiZs9t8
	 lEn9tg438NEjSPZ447fEgCjb7ozuupyo1lVW5lC4i7NcJFGoIzrkqMN1eU23Stz1cusRD
	 v6CJpDx6Nu6t7HcH7xo6r9/Q1bzih9+musakNnhGhPY0tIxdHOdyA075sm4NfRcFHVQ2W
	 scJCVygY7ef/Nc/LQo0zPlIChS9vwVdgKONVhB3ZUdYhTE4A97qH0OkK8wmLPp1PG/XaD
	 YS8uZtfyz4UOJ9ELp+fpUXhZeCbj8SZgTkHrzWj7TC9ftb49qCVyKIE8TC4uKcJE8DA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332592;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:In-Reply-To:References:Date:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=y6w2HtbHrx+VyuJgthRJpPPyzPOy1Pg3Y1jtDrI2vfM=;
	b=Sew7Z+f5wRzvvp8PHjOjlt6UePGK3DrnZaWGJPMQzv21LcGIG1BS35ujGcXBYJ/U7smI
	 9aDT1qLL1P1YhjUOdZBR98O2/Mjo4bl4cz7EBVGuRKHpp+r6PMN07E0Q/sutQFgd1c4qE
	 InzpyR6poI35ThUk2scJy4fcL8DJ2NeBIiZWDeHpjA19UBwBWVrlHTQm2g6pLtrOyQYQJ
	 Td5tWZuNxIwtRGLb1c5c4FCY6nKbsNkzxSQK1ZHISBha0y4cyDWcVAkmDvNtu9Mb1GvhI
	 r+esVccnVUZhyZVv9pLKszCn80ZcPBuRHIMQMsA0QItcj0LYlf9VgCqDzM5SkL7o7Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=G5uPyMOD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.8
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011008.outbound.protection.outlook.com [52.103.66.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E07E606A32E
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 11:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E07E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=G5uPyMOD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BXSuLaGhqiEnszOCScyN+2jwHJ5iHHCRCvce3NSTFxgBap1mF6Kk/F4JM+Ji4exebsDZaDrJ8JsMDwiYkYn+4x8Y0klewrU3HDvBsMpgYC/YTD53a8uU/1YwPnJuS3t0cyFEwD0jeDzUCMizGNot8oTE2V6yC5q+t8Z+L5skYlFsOkCDcRrlQB2DssHVyWT++6p6Ih+hnieHLmXjwiOMWC9V/m3AVKTbH5VlLHrpYxtFVAtLcQNK6BOzzUED/uP8M+Do+UAg/yQxEnQzzLwMJgej2EPMqm8uHwr+S1fkpJewsxWyMm7MU1K00Ad9AnU4L011Im9ne3R0o1Nr/mvyGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y6w2HtbHrx+VyuJgthRJpPPyzPOy1Pg3Y1jtDrI2vfM=;
 b=OZITGyKR0c8gWl5OZOQGzL+p1llxESHCAt0CRu/hqDiXl5TY83cY64TSzMPTjWLfkgfmTodhBOiS0PexvQjo3zmNMzugCWLYeiXeuUnZTfpA8tDsIyNh6y0KZKQuLYKn5eeT6OeImTdpzfOy2rK6biUNYaX9ftbS53Jj/clzG7uSd/3F/tYkCt+QjOmuAPrXONkQufdJ2jQmp48ad1h22+NjpqDUQ9JYlwJN0W9Ww2joAMKURA4k36yY2RcwpkJBNXFfG1Lj6ZYVgp//voniiAEBLd1sixx7CoIQ48v8oAMc+ZBjMMBCBW8qH2gOxnP+s+v496W7nAbglAtMbZqalQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y6w2HtbHrx+VyuJgthRJpPPyzPOy1Pg3Y1jtDrI2vfM=;
 b=G5uPyMODH/gyB5air93RL3lIte635vt9yTEKpyivn11BffAIxrd/CL7x4Nw6bl9rODnYaI0wbRdiyn+Tqe7EID2R8l+L6wW/oUSOx7np7ROG4Pz86eofQnv7QbRt6R5y/a2T3b2L7k8kpIFJeuFvsIFpLOZnXbz9KZlxqrxnDtihgs/CnNJRE8FGMuZlQjN9KE5TKZM3SxwH6S1HCuJ6cQMkTeKctQivX+hlIVaAiwWD0h60it6dJ05/mtPrXYoZ5k5IWpZ7A8AgtRVHvOI5fL/x09HCEyLfCje53XRt9ilvcZNaPg9wAJL9H2Dj5WTdpzgP12FDOrHbPJ0kWpsuAQ==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TY7PR01MB14457.jpnprd01.prod.outlook.com (2603:1096:405:240::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 11:03:00 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 11:03:00 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH_v3]_virtio=5Fconsole:_treat_the_ports_a?=
	=?us-ascii?Q?s_unplugged_after_a_failed_restore?=
Message-ID:
 <OS3PR01MB10251724DBF2D1D4C4941B8B8E75F2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: "Mingbing Zhai" <zhaimingbing@cmss.chinamobile.com>, 
	"Jia Jia" <physicalmtea@gmail.com>, 
	"Stjepan Poljak" <stjepan.poljak@gmail.com>, "Amit Shah" <amit@kernel.org>, 
	<virtualization@lists.linux.dev>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261215022235-mutt-send-email-mst@kernel.org>
References: <20261215022235-mutt-send-email-mst@kernel.org>
Date: Tue, 15 Dec 2026 11:02:50 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: SEWP216CA0087.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2bf::14) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <16e4e481-fe01-4cc7-a963-cf3484078b54@milk.local>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TY7PR01MB14457:EE_
X-MS-Office365-Filtering-Correlation-Id: c18209b7-b658-45ab-4ae4-08df5a9afb40
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|51005399006|55001999006|19110799012|8060799015|25010399006|24021099003|15080799012|5072599009|24121999003|25031999004|22091999003|6090799003|23021999003|1602099012|40105399003|10035399007|440099028|4302099013|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?cEM3RW12UXk5VVV1amtVMXdES0lOZ3BXejNmVktlaExpSlJOZDRtMElSeElH?=
 =?utf-8?B?bWFLRXlWOEd5aFFRbm1vaUdnRmhpZHk5ZzFoSWlqUVpQSHptOFZTS0VDRkV5?=
 =?utf-8?B?ZVJrR2owOWw5N0JabEhTMUZrVDFaY2xzSXhZTG9PeDRZdHh4eHltdnQvY0E2?=
 =?utf-8?B?S3FhVXVhZmh1QWRuWFF3WG0vdWZ3NTQ2UTdYRFZONEVFTkUxK2pROW9OekNo?=
 =?utf-8?B?aGxISFkwbnNkQ253UmdiWTczRUNMdmVsMExEWkp6a2lmTy90b1ovLzZXYkZP?=
 =?utf-8?B?cHllcVI5Rkx4NFc0Vm4yZXQ2SkdVUUFYU1Rqd1lKR1JHNFpzaldkQW95bGZB?=
 =?utf-8?B?SWtHMGNDV0FBZ0VaaThNZGFVYzFPTVpEdE5EYTc3b0pjeXgrdTNQSk5UdDJx?=
 =?utf-8?B?Z0FnTU12REtrY3FDM1BhVnRvYW9MT2pWL1Q1YlZPV2Vtci9LYmdOOW93SnFq?=
 =?utf-8?B?Vll1WlY5clpBQ01RRjA0YXgvNTg0Y1dKN3YvZkRQYUU4THM2OVZOa1hHVlJn?=
 =?utf-8?B?U2MyYWZXdXhiQmxjS0xjZE40YlRjNEVOMVBkZzR6K2ttK01RSFdmZnlQUUdX?=
 =?utf-8?B?aThXRDNmK0NaSnhLQysydGU1ZUlLSW1ydVZieU5xUzlla1Z6VUtVdkRLaGdk?=
 =?utf-8?B?ODQyd3h0KzU5YkU3SVF3YmszejQzUWtGcExXbUVHTkl4VnJDZVZBcGwzY3RF?=
 =?utf-8?B?R2tZWS82b2VxMlV2aGhsdm8xa3R0RUpZZDI1dnkrS3lXU2NsdS9VSWRRTlY5?=
 =?utf-8?B?VDNOUG9tSUhDcjZzbk1EMi9kOWZaOTlCQi9zcmtDLzI0ZWxGcnd5T3g0cHZP?=
 =?utf-8?B?Sm9OU0ZWeW1pb0ExZHNtRkdKK2E1TzhEY29PTWNscXp2U1ExaEl6SjV0R1lw?=
 =?utf-8?B?TTdIZE4zSkpubVE1TUsrejNwaE40M3E5UUZwK0dHZ0dVVW1GZkM4ek5xTWR2?=
 =?utf-8?B?N3VlRENJODRudzcvN0FGbkhVTWJIajcvdUQ1NURibHNkR0RUbGlsdDRpOGNv?=
 =?utf-8?B?ZWRUVlFWOXRnb1l1R3FQSFBJc3E0NTE5VWpCWlErc3dqOVQ3N0JtOVphNXBF?=
 =?utf-8?B?Nk9RVzVjQStCZk95NXl3bVhDN0xRclFiL2JabW9xc2I5bTZBVVNXQ0ZvTUxz?=
 =?utf-8?B?ZythTnF1MWNBc3VmMVFDL2V5Q3RPM2Vkc29oSHVmTjVxTGF5L2tGWUNBamJL?=
 =?utf-8?B?TG1uQmVWR0lST2hPR2Q0L2ljZFlRbDlPR3oxbHFPSCtsVy9wWld3WUNBVXlZ?=
 =?utf-8?B?L0I5QXh4UjlhZk9WT3hGaUl1bXpFMytiWkVXK25LajNzK0wzckl4UTl6dmU1?=
 =?utf-8?B?TlU0eDV3emVkSUsxVXR2bTIxb1J0QXRmampseEVpcWZSQ3hZbFovZkMwbVdL?=
 =?utf-8?B?QWpwUDZnZ0p6U2dyVDZpdEIzMThDblpTM3ErdGRtZGw5WURldi9ralZML1ZI?=
 =?utf-8?B?djdDTGhyUVBuemZmSndabVI5QVJGOFM3NWlZNUJrODhOa3NqYlF2b21MNitV?=
 =?utf-8?Q?QJzcuVG4lYuFvYsrIqSZS4hUIOi?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aWI1SVg4NGxmVDNxSWVvVnM3U3F3Tm5qckxaM1hOd04xR2pZR2JJWDhiK0pH?=
 =?utf-8?B?YXltaHZTR21ib3NtMVRHS1lIeFZhL3NFRm8raTlPbU9iT2g3Vml3SHRKRVNr?=
 =?utf-8?B?cmdYNTZ0aU40U0NjeWxWdmUxLzkrWlliVHU4Q3U0NGVtRmtka1RiYnorVzNB?=
 =?utf-8?B?bkM4TmtjZ3hQUDlaMFR1eWdFdlpMNDJuMVlLenpzbm5ZNE5iYkNUYitMRkZh?=
 =?utf-8?B?RzB0VGNDTTNXN3M5K2I3a0ZvVTRQVXFaMzdleDVtSUtLYzVEbFBNWmdVR2pX?=
 =?utf-8?B?UEpxazV3aXZhWExxSlI0STdjeVBscjJUUWVwL3F2UVZkd3JiS0N5UlcyYjVh?=
 =?utf-8?B?Q3BhVnBmOFZ0TjRGVE9rQ2lDVmdHYkMvTDhxN21XMWd5VkNKVHJyWkVRR0t5?=
 =?utf-8?B?VjNqeXpPajdJcW5BR05rc1RkTVNNSTZ2Z2tBT2drbXhwRTdJTDYydVcxN0Qy?=
 =?utf-8?B?QTNqazFuQkJNcFlBSWszK2NJdkg5bURPZXFycXNJTUFRTHNNV2xFaDJOdEU0?=
 =?utf-8?B?K2o3emdCU3Z6WWhZbXh6L2Q1OTdoT0t0Q2wrWTN1N2FLZ05Va0xZVnZpZ2J2?=
 =?utf-8?B?NW0rQ25qWVJoS3VGTm5zZmFtN0dtWDM1SGdUa3o0bGRPUTZYNnNYR05SSis3?=
 =?utf-8?B?VTFWd3FodnkwQjZEQnFWR3JFWnM5Q2FGanBxVGg4WjJZVXM3ajI2dTc5VTA5?=
 =?utf-8?B?ZFZqMUpkNGpEVnhxMVNvb1lueEZYQU5LeGlYcEhDSlRncFk5d09yQldGVmVm?=
 =?utf-8?B?UmhyeG1nbmNCcFJMdm5pYkltV2lxaDhTeUQrSWxLSzU5aGE1eXlabWpJR29J?=
 =?utf-8?B?citxSVBKc3NJMmxVWTR4Yk1aQ1FNZkVwL2dVZmtuZFkrRll6SGJFa1dBeTBQ?=
 =?utf-8?B?RXQ5QWxXL3VLWlVZbDJSbWthV1Rpa0ZocTBSMk9PRWUrV0ZvWGg3S0Rxa3B2?=
 =?utf-8?B?cC9IQ3lXNlorQmEvWDVwbUUvQmZwMUY3ZFZFSmZ0UHAzZnNHQjNYVXU4NmEw?=
 =?utf-8?B?MTQ2TjJJQ2NhVWNKVjEzT0VzNEhCTHkvMHBrd0dmeElaSDNuWE9PVklRV2cv?=
 =?utf-8?B?WWxtcVNIQlNjNWIwMmdmblpSbGtHUmFnYmZxOXZDWm5EZGtQMTZkSnVhRDRB?=
 =?utf-8?B?UHdkYm91VWlFWUR6ZDlqSE9jcldUbVAwTVUwcTRzRWhmZEJwK1NOb3NtR2Vs?=
 =?utf-8?B?YWNYK2ZndEZBNWU0aG05VzBXdEpGYkNmc2IxRmQxNUNzeDJSUXlzMG1SNHhm?=
 =?utf-8?B?OXJPQ2ZmT0JUVmg1VFJJUjBkWnFLTUlWdU5QWjdYZldSdWdvb2tSRzh2aEFr?=
 =?utf-8?B?cGwyeVljc0lPeFpsemNpZWtqMFJFOG9hSWZjSVBtdWdzRlhMa2hRRWVhWlUz?=
 =?utf-8?B?UUQvbnhzWE9pKy85Tko5WFk4YTltdE5wM2hBN21rV3BoT2o5ZEtBT1hXYnVS?=
 =?utf-8?B?dzBSMDREdFIweVZRNHo0SWE4a20zRmV0QmFqdVNJZ0JMK2ZOWTBMeTFzOXJV?=
 =?utf-8?B?ZUxPSTJRVGZQSVZhNlVBYWhzTlJNcEhLVFhRRUgvSDE2QUJWNGF4cDJDNjhl?=
 =?utf-8?B?YkhhMGpoL0JxK1VQMi9hUmdJdEg5UE5QaEZVRmZYVEx6c21BaEEwdEVvV2FL?=
 =?utf-8?B?TkZROVJQNXMza25rKzBOaWx4K2FDaEJCRlp6TjFTWW1OaW4xdHMwYUV6MjRN?=
 =?utf-8?B?dEN6ckw5VlN5UXZaOGdzbEdETXFzYjBVdXdqVGtHMGNEd3lEV3lTQkpVbitm?=
 =?utf-8?B?UHpFR01ZSWVJQ1JaVjJ1Y2ZJKzBlQjVmMC80U3lqcDF2ekVKaVRUOFhTY2Jw?=
 =?utf-8?B?cFZhYkd2VlZ4dUdKcERWTkFqY09HMGlPeGRqdGR2WHZwVXFVOEoyMUNxZVFO?=
 =?utf-8?Q?bnKogZRSjk5hc?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: c18209b7-b658-45ab-4ae4-08df5a9afb40
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:02:59.9639
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB14457

On Tue, Dec 15, 2026, Michael S. Tsirkin wrote:
> I am confused by all the warring patches here.
>
> How is this related to the issues reported by Jia Jia
> and Stjepan?

Sorry, my last reply had no quote. Resending with it.

Stjepan's one isn't about suspend: unbind with a port fd still open,
then splice(). Both Jia Jia's v2 and this patch fix it.

The rest is the failed restore case.

Jia Jia clears the vq pointers and uses pm_freezing to skip the second
teardown. This one marks the ports unplugged.

Basically they disagree on what state the driver is in after restore
fails. Nobody ever defined it, so each fix makes up its own.

I sent an RFC on that:
https://lore.kernel.org/all/OS3PR01MB10251C014940337C397CE8A51E75F2@OS3PR01=
MB10251.jpnprd01.prod.outlook.com/

