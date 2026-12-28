Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798433283;
	b=MagqK0cHxJTxcID9meV0mprhWWHIcxxdQuKvsglabMvKnfnYWzsmMnlJqUgXhQdXSbT6
	 0U4zqLBGow/AP4Po3DxkmtKK1LO/PODHuhihIweEE7FmSuKNw5MNeOWvOHX4G/K0Rem+F
	 aF7F3KfigUm4nyOnSJHWkho4znXi9INiz0Zl3PNbXVu2IhBxopr0DFob/1gRXGwsW6mkQ
	 swoR0I/FOZl53r8Voq/SWjPJzlIyhHx45m/jSf17bhUlGCvwjDfF5lbPRaF4g6F6BCGXr
	 dTeu/TkqfUADBHDz95IVYwAGlTPmBx0wKHsI4TsYawKnFg2s1SnXz8JvmsV4IT6Y7Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433283;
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
	bh=C9X/wLE/m6bT3jT0KCHlQcJNm9K2Nwv/7tLBFUe/WwM=;
	b=wm9H9utokMGzPHzY8pVHQkFqR3sVwiqtCALCaelrmtK4L1tdALlZGHiN/6hUEDmMBw54
	 Wty3cuqk1uSYRY9avYclMv7jratUpPPLQAbKMhKrE9WkliAVd8DYonoByABRlO+/z5QOH
	 vmH4Xr4pNXRFBx0IaQwsJBQNeOrGH8zDs/uXf2Hof483JrbJHMt/8raqNMUjy9ngXOqHv
	 r5O0AVO2PvvcmLdKedUrMmpOHsujdnW2YjFCmuue0HMik8xXhq6D74og4GUuhGRdLnLsw
	 6NmiqVppaKqkIEMjtmWTwE75Xwks4zsNnE9VG83cARvt21OrxMirMyjkZlnAS7s8ZVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=p7ybSNpU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.5
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010005.outbound.protection.outlook.com [52.101.85.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA8E606A682
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 04:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA8E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=p7ybSNpU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vWFdWZncv5jOr1FlsUqUlTSWby4tdlv9pwh6BtsqSKSIL8/dAouPUGxMjXjgpLJRlUSE5Di3ObGIIJ0v/1ccVfBQN++Wlph9HA7bNZKb4nU3zAgt29fLnLDNwXgQhDL2UJD8ZPvseRudEIARjNYGPb0OLCiXiO26qUgs4iXs815jXgP2mznnXiLGcdUpauOIoQ+T6X9DpN1s0F4KXtLnQ0kvoe5gWuipvGnH/fUo0Dgu5YntqIj6BqhbnTx4200zKuAtwVzomGMNZFvMT/4800gFexPzx3a8DSf6IAxKSMD60Z51ZSa4FKALb6OrO9Z1noDkKf6TrTVaR0izVNraCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C9X/wLE/m6bT3jT0KCHlQcJNm9K2Nwv/7tLBFUe/WwM=;
 b=r89OIpP++hwByWoeYQJiTqejkKYVoLT15HhZKNv6VYbyaTJ6LvpVVbX4xQJI4Vd4Jv4LPWbh19lRcymMV4P3J/JnGTLwNPFC4kn9F50uauO84b2DUrI6Wk4Uo2yq3AQqojopLEJNcwY035xsaijMgrRuMdLxj4VSQQBWezfi9QxutGPOXowAk8+3rMJ3UzZ+rHQLB47HuTiIA4VAC0wE97+nbLTzf6xY/vGEdlf5Btv14CvwQtnPcm6hTtGVD0x1kU0GviewZ8pl2Dm5b3rCn3r+6IRexdCEAu3yQRJAppJE7VTwGln/wqQ+teJhEB9+v/WCmDruP0/Rm5GJZrBmSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C9X/wLE/m6bT3jT0KCHlQcJNm9K2Nwv/7tLBFUe/WwM=;
 b=p7ybSNpUV1Geg9UP6mWB5jr/ewkDJRQxfM128JYmrHH9Ub0qZNCzNJ6daRpCe1o7G2bgDUVmowekjGwMlDTn8X9Sux3rgzebFUftG0GAmPi8R5plqZx10IlVmA2orak3VtYDpvgkKJcziLqwfje5JiQAb4XpWn/Va/Qkx+D+HitR9AewDlZSRCTjd/mmCVMmF5i9sxXy4R/2Wggp8dckvhFrYc+vKsx6eORCmxEpzcJa7OWCkB2Vav5ojpy0s1BVXja5LGvmyWrmWmCl3j2clZRxZnieZ6bua2i4S+1JPWjii5OIAuJO1hFn1HeUSqxeCiIhbBSOyMHzO/uL5AWXrw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5705.namprd12.prod.outlook.com (2603:10b6:208:384::5)
 by DS0PR12MB9424.namprd12.prod.outlook.com (2603:10b6:8:1b4::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 04:47:58 +0000
Received: from BL1PR12MB5705.namprd12.prod.outlook.com
 ([fe80::9f7b:f445:12f2:f2b4]) by BL1PR12MB5705.namprd12.prod.outlook.com
 ([fe80::9f7b:f445:12f2:f2b4%7]) with mapi id 15.21.0755.011; Mon, 28 Dec 2026
 04:47:58 +0000
Date: Sun, 27 Dec 2026 23:47:57 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Alessio Maroni <alessiomaroni0@gmail.com>
Cc: yury.norov@gmail.com, akpm@linux-foundation.org, david@kernel.org,
	mst@redhat.com, jasowang@redhat.com, eperezma@redhat.com,
	linux-kernel@vger.kernel.org, virtualization@lists.linux.dev
Subject: Re: [PATCH v6 0/2] bitmap: add bitmap_empty_from() and
 bitmap_full_from()
Message-ID: <azHpuveL0cYUqQ2s@yury>
References: <20261227180344.65232-1-alessiomaroni0@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227180344.65232-1-alessiomaroni0@gmail.com>
X-ClientProxiedBy: BN9PR03CA0274.namprd03.prod.outlook.com
 (2603:10b6:408:f5::9) To BL1PR12MB5705.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5705:EE_|DS0PR12MB9424:EE_
X-MS-Office365-Filtering-Correlation-Id: d8fb091c-b818-42a3-a7ad-08df649dbec3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|261223233116899003|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	IPqZXCwJB9s25usY3mDClgqFaP4glX5pWDqpA84wW+bRuKrMKxc0bottqLIU2KMH8gxbBDcK5I9PgFHZ14Gz49Uc5GgorkqzDczOdMVNi14Z6Nse/woCEyEwjYSuoZ1jFJvaVFbh8aHmyz87otFvYOpasT7UlrsPYyVrzFI8ewKA4DrlKJcTEZOr04KqjUc1q9/v1AFg9WE70gTOvVU/SnUDi6qSMCBguydAzVrHfpoHqTS0mTR3GxMvsSgWCFsVXa5K8pZQnDCtHb2bi6fYqkK9tTI8pNNPxUnhcLNW1DwF0HzHctzxh2g73LwgoepE+sNmsWeEA3/E27Y/j0SyD5e7NpzDmCBqTJGIEQGnE4g8nm9gIMpcD1zCGOJm5UtpuZNI3gacX7X3/BP77bmMmcz1IoHPIaJg+jfCezvS6ZKmFs/r5o7q022Wuh0R5jGDZs2ZmuRo/Q11gPKgdzgHcjzHxNBsPdDMiRW8KSD8An6XYQePxf/x0xCK8OKbEa6CJ8nks35PLk75Q9QpllwEpS8Xjjf3BveTOAayuzXeHDIflbClCbUSoSHLe4Iybzcd/1wj1dcsxS5c318igW8ZEzUfQ/q5SKg3e1Hjd12E0Pw1Obfm+FBf47lDt2mMAAyu9q/r9OarjDnyR9KKEMZOOhlbbVGt9BIl+TSLvKNlqK0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5705.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?f1ZNGlQlhKz5h+jHBzg1KRR06MJZluK7ehl8DpbxkxdAPag0S/nqmbutQ4VC?=
 =?us-ascii?Q?iC/juBEYx06cUFk+s3vLW/FIafRF3d25WsOpfnWkD98szpp1JoGEN0CfNOHj?=
 =?us-ascii?Q?WHJdkVRiJ2x1nMoAptlk+OsUp5l6qean0W9M/zO/urebALlTiLkg5OOODBYi?=
 =?us-ascii?Q?rNgickNHQH6kLzGf9J/oJ4kBwo0gBL05GBJJL8ACL//gDQMk6M1864w7jgXg?=
 =?us-ascii?Q?p++W/HfJCkqYrcjglClpt1GxZRvi7ETQswyIAm6Iin230JYcm54VJs1/dKtZ?=
 =?us-ascii?Q?jC5+YAOn9s7NNXNzdLpIa9UYx53JcPfjokda1/BMA1hE4xG+/X06Ww7rZDX/?=
 =?us-ascii?Q?1fegFszRUofU4c4bEEI8MUetB+oKuFdY/ZcnpmthbfPYHGstmd9Nc5ngjzSx?=
 =?us-ascii?Q?30aMS4DDhcCDbJmXnSWGu0kxdxDZmiV8QHHwYcnh7dHR2i5jWcxsp54XRhN8?=
 =?us-ascii?Q?RqYdtOHJ0+VhkgH7hKBRHVF0ZafBOd+NmP/9rjIHXzVSFuCgduMebVDgEWk2?=
 =?us-ascii?Q?bP0m6IJRx1xXueZ+26KC4nkXWvOoNA7cmSBHfX3tltoRdDyCEYIuTA9lb4Uj?=
 =?us-ascii?Q?lqhWSu37PN4F1zjZ6iZKh7CuxP8tEWcZAhllcpDbFoFCK7apguREdQUOni9t?=
 =?us-ascii?Q?YluiFHPeZNp33GVMTpXCXF69IBqxOpx/ls5lVWFgncKot/O/Sk9Fcy0jMm7t?=
 =?us-ascii?Q?shw792HqUDJVJnAo8BN3JFcHKyOn/eBXMT6BA0uCHnXeSmayB1l8b0WNqGlb?=
 =?us-ascii?Q?HVOzmTqXk3cviDkTjlacpMZBJqRX3a6yg3HOK4BHR3JTxsEgIo0kq090OmMU?=
 =?us-ascii?Q?+Ljtk9TwUf2NK5JSSWz9zbpNytjpdzAv3Ew8GICMKkC+Z1YxjDdrf7ddujB8?=
 =?us-ascii?Q?Jpl4dfQSxC1yf4feNHUuwyAZNacjgJMU/ddvOJRuHcK8GPj0w/PjKAvLG3ml?=
 =?us-ascii?Q?jVud9MDAj3npUpiqriCDfxQg7XxAGM2cxdWAtBcjNCnuReqwGYDvmC6xfell?=
 =?us-ascii?Q?Qs8nmBsMNttT09vP1Yupix5t2q2KnyNbORO5ykdbya/rk6njYpFlwXFmJmO4?=
 =?us-ascii?Q?JqDnrJfEej+OX8KU+tqc3RMjkQiVOF7KWFUtKAR4pg+slslbN9gZd1CwbmT0?=
 =?us-ascii?Q?oYomZJ3aWFLDNiHPLhIS31kHLJOS1804dLBBtJ84hl+M0T2Tp4kzVXr4zjT7?=
 =?us-ascii?Q?t40BPkrM7XWuRZ17b4D/xE4TTKxvUY8iG38jY229KYIuOys9MQmIfVgUNrXq?=
 =?us-ascii?Q?TAY8d8siDzGho38FuopchBbBkBbT/py2O7I1jrR0rbMDZJ1smUCpkpXsUc39?=
 =?us-ascii?Q?9bxSX2fLK5ocTLgG33boP6mkH1aZJ/ATxIwdWAzRuVIqrspDVFc2/Q0A73t+?=
 =?us-ascii?Q?tAOD2xMGLrr79lm3hYF4koBaKOiN31L9YHPGepNAnKuiaBDtXEeoxWaNatb+?=
 =?us-ascii?Q?oHv0X9zstEkKazwgHvJIaVmK6VPrekzxwB5u41Wye6VM89qPNFf6+chO6sRW?=
 =?us-ascii?Q?0C93v8+Ul8aaKmZCOuprJPBP00tJJ6cbbdNcKdlHH1b1AN5AGEOENcAQpqTd?=
 =?us-ascii?Q?OEtnGHP7yi9N6sBLe8nzv3fhLoGNIggvXnkpXK1KejafGYECrLUfW0wcz8gL?=
 =?us-ascii?Q?oMkt/32w6U2UtumguCuy3z9hOJyJbZ0tUGlH5FH2om4XCWDS9zynJH5QaciQ?=
 =?us-ascii?Q?uOB+mrI3HkhwSsf/J3/89CB7kAUcKr+80ztFoLqH2pg51t1l0B/ggKkiXjCB?=
 =?us-ascii?Q?LHdA4Xb1vQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d8fb091c-b818-42a3-a7ad-08df649dbec3
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5705.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 04:47:58.4534
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LBlNk3J9B7ksjQR29LfdvewGTrQm8YKUjHyeQx2sY90Ufe4ysNA9xbkvy9OZE5Xa26A60DQUS/NQjxklfib7Zg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB9424

On Sun, Dec 27, 2026 at 07:03:42PM +0100, Alessio Maroni wrote:
> Add bitmap_empty_from() and bitmap_full_from() to check whether all
> bits in a bitmap region are clear or set. Use these helpers in
> virtio-mem to replace open-coded bit-search checks.

Please, if it comes to the next iteration, add link to v6 on
lore.kernel.org, and any relevant conversations, for example my old
patch adding bitmap_empty_from().
 
> Changes in v6:
> - Route start >= end through the find-bit helpers.
> - Remove tests for empty intervals.
> 
> Alessio Maroni (2):
>   bitmap: add bitmap_empty_from() and bitmap_full_from()
>   virtio-mem: use bitmap_empty_from() and bitmap_full_from()
> 
>  drivers/virtio/virtio_mem.c | 11 +----
>  include/linux/bitmap.h      | 39 ++++++++++++++++
>  lib/test_bitmap.c           | 92 +++++++++++++++++++++++++++++++++++++
>  3 files changed, 133 insertions(+), 9 deletions(-)
> 
> -- 
> 2.98.0
