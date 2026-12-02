Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223950;
	b=zMFk50C+uUi20pVbyxUSXMYvASrxJtIsUiJr0AH66vEbjxEMb/SbouHeiYtMB+fZML0w
	 q6b6AYCNusz9q+hVryVAEs+QTDyUdpDqx03UDOnn+GRjBXC8bj0eRGNs/rXpsC6epv491
	 mPLwggktkY3fk+p4JUIKAJlHR1ST9QmeBIEXGIoHAvOaPWar72RTnlA7y480W9vYxgp7l
	 Y6ZoBGJ1i8CFCz9aGDdbKZhrExX4prYeqxH4f6YFnPjVrloo/vAiebwDePrDcvX5rmKg7
	 TUIg2JdinyfxYNdYFJiRDh1aKfoPBsrBuvyYqJW8nbfMPoz2T4mKd9XQEKQL0Uzhvog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223950;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=ROwsUB1y3S1rtzpG+CSmvhHKHJC5PSxbyX75S0wbU9M=;
	b=U35YB6REKcYhqCzqu5F19XHoRNi2kFfJFR6PwdRmc7YvkoSxRbmvUbm5QSP6ews5RClL
	 u1MmxWcr5gIODoQ1rkqEXkCR6sYLT8j3aIQx44caPHpu/RmkjgZSg6/BVS15qd9MKIjKI
	 jbZwQuYYwpdbLd/TSttpz7AHsUvWdNF7BKAaG0Ylf4jPhRsJPbvj6o8JhE+JhcpzQaPIz
	 Z+x4OKtVZYkNER4knIhOPzyEPo1kA0FPn0KJLKv+wqzCru3vSyYMchCCUVvviCxgDblzs
	 ku6Cq/fDwQ3r9Jua+E4tmyVErfz0tbDQKavC+2fBzF7Zg6n6NoSjHkTVKyTIc2svooA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SnQoGmHe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.56
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013056.outbound.protection.outlook.com [40.107.201.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A008606A323
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 15:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A008606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SnQoGmHe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cwdT2GDlxaxhCP+JzBi74OB2ycLAJN82NO4JjUayL9YKJR8sb05GbCK8kmOgfiEKDNLG5P0rXpNteq2dsNgZk0TdiFgjyHi0S5VFy6oKTy6LNRGwujqcNfFw30+TPeSzeH97nZa2qXSDYFG8Js3SWt5BU3XKElVRGkG7XVrZNHMljs9mHviABMZpWCALZDKkCgO5BXiDxuE1KwPoNLGPKMxcjgxcGBZvxSL/JfcyL5KakF2uyF8Z2uXC6Mp0gtzCOmHYFF0m1RZkoz3AQntTOvaKcf7ZFSxzlEQfxL3LTUe6kTr/0zr2jzqDjqsQNpk8wY0wtHW6RjDvaQDv1wJYSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ROwsUB1y3S1rtzpG+CSmvhHKHJC5PSxbyX75S0wbU9M=;
 b=EMbNjzKrmVmPLp3rxbTVtLQBWlqASQKzD6wipfCkp1GiRDLlNwo1ba6Quedvjw/NzPgS8tDJk3y9oaMDADqaLh6TGKR+d2uRJJh7F3HOhqB2Y9o68vaUqhdnYToL4ZDZJ/3GzVl9Q9O9ZZ259IsDQA0+FuRuYS5oJH/t+dCKP4BvXHb2XDn1cUmuEu3RDK7vwvakKcNsgkNK47YXs+aXq3Ko2ctXn7Xgw4tw/JRh6lxd91wUg0B0xwl1J9SToc8/UmNGTHQ2nYeXDkficxgrPpFgLqyjFLh33Jlfw6BOPlNwufwcTAPbQYDnE2poDqYgyLL+FgKK64jIc+He4y3ZiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ROwsUB1y3S1rtzpG+CSmvhHKHJC5PSxbyX75S0wbU9M=;
 b=SnQoGmHeqWFM4fnzAxhc95r1nyicnLa+YaLUk3/ahrvMyrVHzU4J6x4GsQh/UzoqQdhtLpuDRy+4E8Cysm5o4l0XvynYqf5g3RDVEsgNoE4Fo96geUumYZy2iuvAIK8hnS7361DzAdWm4MTuPgV2K1xlleliUNSwo6iwGTyrdSs6O4qKpsVP2hxZxJtRKEXKKbZYTn3mDFJb1SToFO4tkXJYnYUt7t1+izZQNPf5LinuMVreWZuxMZrAq1dkfkP0tuixPjqAbDdqXDW+bgOzsV7MBHIi1a/PocUOVv24K1R6c4kipayXwkY2HlP9yAhlNX/wqqXPndLpfFYM+LmNcg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by CH3PR12MB9316.namprd12.prod.outlook.com (2603:10b6:610:1ce::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:05:37 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:05:37 +0000
From: Shahar Shitrit <shshitrit@nvidia.com>
To: netdev@vger.kernel.org,
	mst@redhat.com,
	jasowang@redhat.com,
	pabeni@redhat.com
Cc: virtualization@lists.linux.dev,
	parav@nvidia.com,
	shshitrit@nvidia.com,
	yohadt@nvidia.com,
	xuanzhuo@linux.alibaba.com,
	eperezma@redhat.com,
	jgg@ziepe.ca,
	kevin.tian@intel.com,
	kuba@kernel.org,
	andrew+netdev@lunn.ch,
	edumazet@google.com,
	danielj@nvidia.com
Subject: [PATCH net-next v24 14/14] virtio_net: Add get ethtool flow rules ops
Date: Wed,  2 Dec 2026 17:05:02 +0200
Message-ID: <20261202150502.3350030-15-shshitrit@nvidia.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261202150502.3350030-1-shshitrit@nvidia.com>
References: <20261202150502.3350030-1-shshitrit@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL0P290CA0011.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::13) To BL0PR12MB5505.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL0PR12MB5505:EE_|CH3PR12MB9316:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c83c2bd-b262-46ff-3b0b-08df5085b909
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003|261009223027099003|21046099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	oYQJ84GX+lul5q2gIVsV0lAg7sv1mig+PIarersprEJssWE9fmHT+PY1FNzSJ7bnCVVA9oB5YF6sx7/VKlglk3lNxcK1yxyV0G2EMHAGwZM2IhHosWSY/Z9brcoemkIOFSmZep7GUBvFAwgU0U2O/22eBa/9TXTZcRP1RSa84cXOqzom8JREciDyvjCwFBtz3EWdITqTsifGt+rONSdsXBjZ9kE5PKrcCvSAeOwMGDA60LGYRpn1McS6DPBTwb81lai4UELs0FDzWt1h11QCzkZlj5OLEKv52k14p32hVO64/9hBBGMie5rGRcs089iDS0ZLUQsv3auzPEJ3poaDiphOTRHTQZ0LaY18ZQdXwvxNeLZKxt5EiYeZwQJnH6cmSSChyrfaOR/B+2GZJYa3OTi1T3HQlASgIcgJOoDnSz/chg0N8KQNCfJHfUf4GhiubsTFzXvkmHmBMwkTNZpLCYwrBju536WwhcgAUBs5wiFk7U4MEHcq+IateArf0mUoJGBxDEyDCr0x842UZhPZ1edex13/SxvS2AEb7YI+kPzEv4jh9HMzbi9dyvEv1XWn0VUlhHr5bnkfRzJ0ilMkpxCtSD1SoXLHetmv8+GYV5br8hBSIEeFbZkQrDoPj0F7T/r1NGFNm4qJ9Yogu08MxC8ixgvqhOWHHN6OSzW5Rhs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(261009223027099003)(21046099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3OySQ4/vic7Q6qAIQ8mmdLQB4vz4NjDB4UdzWK2pjK64HdWYlj8V6EOVg92m?=
 =?us-ascii?Q?dUnhL+6WZ9ZDfD6Ugnhjq9ID+bYNE7yKe96gE9ZXvgu88HJ3UWeOvy/nAm3Q?=
 =?us-ascii?Q?5wbr7ugi7ekNCqkpkS3hxPoGbfDmPLMd1NCxEVA7k2f8i+/1irircU2SvjrC?=
 =?us-ascii?Q?ZRms2TSGJ2oxxy2ryLKY9tvTHEVZYgUpGIllb/s8l+QQGd/0Jn2+QPsBvgZ7?=
 =?us-ascii?Q?tqWI+qjGY3E5RxqnrQocD60/6mlynvKJ7adkLbVXeYYlYg7ff6RrBx0HjyjJ?=
 =?us-ascii?Q?tj3EZRj+NvFCfIQb+pLOZNH+DsnTA4T5o5lvR40L1ohx65mUPcS/reoTQbtu?=
 =?us-ascii?Q?juukhFJFlRZoeGZSJwwLZAaezl0pYlYQZj2MzOgpcDkw0+OgbobSTyLB1ryc?=
 =?us-ascii?Q?6uBs0O66K9fhzD4SbiiaCMYr7iOSI8FQ+HOHsh5C12yXM4fTN9XdjWfK7NHb?=
 =?us-ascii?Q?68uIAPFMtG/lSE8sGVklZaZ+Fl4qKVe8mD8qhxX5yW+oMqRaLYicpFUH8CME?=
 =?us-ascii?Q?lTb0pyVASXYYbz/TZnXncJJ4TCIYQK9mA05b/67oolwFIUBHbctiWFgjb5hC?=
 =?us-ascii?Q?xUG/JFBf3cZdH6gpClZ6+JVZVYaOPWnkC4BPpNfMFQvgk6QbcJw//Y6UD7xY?=
 =?us-ascii?Q?25NiUPkrA75+9DcVeuhYL09wxg9EBd0TZ0CucAi4UWBx5JsvksTc+4zFRHnZ?=
 =?us-ascii?Q?wL1tf7vPXlK0f1nYJHKizg0cMMu760RApVLm9T7MmPgpJN3nlN5uWd/79rke?=
 =?us-ascii?Q?o03rJg53il6sFiMNkb1YYPR3goBzZPhY4Z9Vdr+m5M5wQe31297UzwpWVsYf?=
 =?us-ascii?Q?1USz1o2pfxlG1x8kpaeyg/+YO5KITxC8D0rl06l65eQ63hINEirs6g2RN9nL?=
 =?us-ascii?Q?YYKvmkFt6UuQUjDGw9LYul4TnvgxIX/9V28WKi5SVotQ2cgt2BMWhbtUkbn+?=
 =?us-ascii?Q?EXWCNv3x0Phy0na7/mENYAkguE2MtsHmf3oS3RHcPq7hUqbNKWMsI8/9AX3Y?=
 =?us-ascii?Q?yXhVIIPdxPZCdH7GLg5eR0mQfedFsGhVz9DcemJqRlqjz0Q8+wMxIOmNi8+e?=
 =?us-ascii?Q?PRKhA2Kp3iq991dDyPD7NKlcfpDvXp581AWvCyMM394i0Hn2QP/dhqenJpEp?=
 =?us-ascii?Q?0iEmAjpxBb8RHsJ3b4cuyMYDzTOfJAYiiGw3aGfK3vzFoDFsednsTvxjyWye?=
 =?us-ascii?Q?7hrfUmnrU3Jw5/Qfv4XKzJ33wceUEklPHyJWmOgmlKpUOY3QwzJ08TetpklT?=
 =?us-ascii?Q?m5eOH8KwJoEYrb4ipTev2uJ9a/oQ82bGqQHrGCPtJqdZyEIYLBelLyPRl8Rn?=
 =?us-ascii?Q?doieu4eGwLzvfTTVCzOyZ2CDKw3FtbUXyLGtlAnYWMRVulQ9e5uLUbhWFcqz?=
 =?us-ascii?Q?p8vMLvvCq2q6wdUhYJKa30nSgJxJmCNnmO2VUzQQAsxIUZSTPHb22VzBaGBi?=
 =?us-ascii?Q?kZ0x+9EWaQsqpfRNTfD0mfvmGy7z3/vq5fFpw1mfPhyy3+8k/oHUPj2ahCrs?=
 =?us-ascii?Q?LC61s3MSK27lM142kloqoxJSa/E0xvcXeOP40lc56sVJt41X4nrmsyk+medR?=
 =?us-ascii?Q?UjmwoqlfeTIj0Ko75uB7mpIxS9TE+WheOiCC/YVe816PQh0BhpCXpRKNvo65?=
 =?us-ascii?Q?kNxT/hYG9pNVg8WluCP2mCFpY1oEYGDuCjWAA0ejVvZeCkaumgdr1iY/fv4/?=
 =?us-ascii?Q?/YiFXlpG+rnPVNUxb6b/f4uKifrxTrOiCVA6SB1fIbCjIQwiqRIpyBkhnL6D?=
 =?us-ascii?Q?LO2KPWE+AQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c83c2bd-b262-46ff-3b0b-08df5085b909
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:05:37.7059
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aDt5YzVAXEv2Dpv+uR7MqGqpG/2+Wf1AlsbYeNFK9XRz0/j7fT7lTovGY/goDxJj1gfFqUyHP4rQCzv3gINLFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9316

From: Daniel Jurgens <danielj@nvidia.com>

- Get total number of rules via ETHTOOL_GRXCLSRLCNT. It is
  used to allocate an appropriately sized buffer for getting all the
  rules.

- Get specific rule
$ ethtool -u ens9 rule 0
	Filter: 0
		Rule Type: UDP over IPv4
		Src IP addr: 0.0.0.0 mask: 255.255.255.255
		Dest IP addr: 192.168.5.2 mask: 0.0.0.0
		TOS: 0x0 mask: 0xff
		Src port: 0 mask: 0xffff
		Dest port: 4321 mask: 0x0
		Action: Direct to queue 16

- Get all rules:
$ ethtool -u ens9
31 RX rings available
Total 2 rules

Filter: 0
        Rule Type: UDP over IPv4
        Src IP addr: 0.0.0.0 mask: 255.255.255.255
        Dest IP addr: 192.168.5.2 mask: 0.0.0.0
...

Filter: 1
        Flow Type: Raw Ethernet
        Src MAC addr: 00:00:00:00:00:00 mask: FF:FF:FF:FF:FF:FF
        Dest MAC addr: 08:11:22:33:44:54 mask: 00:00:00:00:00:00

Signed-off-by: Dniel Jurgens <danielj@nvidia.com>
Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
Reviewed-by: Parav Pandit <parav@nvidia.com>
Reviewed-by: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
---
 drivers/net/virtio_net.c | 75 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 6fcc157464f3e..a5fe4a5b383ed 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -6653,6 +6653,58 @@ static int virtnet_ethtool_flow_remove(struct virtnet_ff *ff, int location)
 	return err;
 }
 
+static int virtnet_ethtool_get_flow_count(struct virtnet_ff *ff,
+					  struct ethtool_rxnfc *info)
+{
+	if (!ff->ff_supported)
+		return -EOPNOTSUPP;
+
+	info->rule_cnt = ff->ethtool.num_rules;
+	info->data = virtnet_ff_rules_limit(ff) | RX_CLS_LOC_SPECIAL;
+
+	return 0;
+}
+
+static int virtnet_ethtool_get_flow(struct virtnet_ff *ff,
+				    struct ethtool_rxnfc *info)
+{
+	struct virtnet_ethtool_rule *eth_rule;
+
+	if (!ff->ff_supported)
+		return -EOPNOTSUPP;
+
+	eth_rule = xa_load(&ff->ethtool.rules, info->fs.location);
+	if (!eth_rule)
+		return -ENOENT;
+
+	info->fs = eth_rule->flow_spec;
+
+	return 0;
+}
+
+static int
+virtnet_ethtool_get_all_flows(struct virtnet_ff *ff,
+			      struct ethtool_rxnfc *info, u32 *rule_locs)
+{
+	struct virtnet_ethtool_rule *eth_rule;
+	unsigned long i = 0;
+	int idx = 0;
+
+	if (!ff->ff_supported)
+		return -EOPNOTSUPP;
+
+	xa_for_each(&ff->ethtool.rules, i, eth_rule) {
+		if (idx == info->rule_cnt)
+			return -EMSGSIZE;
+		rule_locs[idx++] = i;
+	}
+
+	info->data = virtnet_ff_rules_limit(ff);
+	info->rule_cnt = idx;
+
+	return 0;
+}
+
 static size_t get_mask_size(u16 type)
 {
 	switch (type) {
@@ -6671,6 +6723,28 @@ static size_t get_mask_size(u16 type)
 	return 0;
 }
 
+static int virtnet_get_rxnfc(struct net_device *dev, struct ethtool_rxnfc *info, u32 *rule_locs)
+{
+	struct virtnet_info *vi = netdev_priv(dev);
+	int rc;
+
+	switch (info->cmd) {
+	case ETHTOOL_GRXCLSRLCNT:
+		rc = virtnet_ethtool_get_flow_count(&vi->ff, info);
+		break;
+	case ETHTOOL_GRXCLSRULE:
+		rc = virtnet_ethtool_get_flow(&vi->ff, info);
+		break;
+	case ETHTOOL_GRXCLSRLALL:
+		rc = virtnet_ethtool_get_all_flows(&vi->ff, info, rule_locs);
+		break;
+	default:
+		rc = -EOPNOTSUPP;
+	}
+
+	return rc;
+}
+
 static int virtnet_set_rxnfc(struct net_device *dev, struct ethtool_rxnfc *info)
 {
 	struct virtnet_info *vi = netdev_priv(dev);
@@ -6712,6 +6786,7 @@ static const struct ethtool_ops virtnet_ethtool_ops = {
 	.get_rxfh_fields = virtnet_get_hashflow,
 	.set_rxfh_fields = virtnet_set_hashflow,
 	.get_rx_ring_count = virtnet_get_rx_ring_count,
+	.get_rxnfc = virtnet_get_rxnfc,
 	.set_rxnfc = virtnet_set_rxnfc,
 };
 
-- 
2.49.0

