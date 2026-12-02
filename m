Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223936;
	b=Z123QEf4KM4p3f6mxqPBr07XDU/txSdd4+2TdyrtQ3swTn4DzKA/iur87Mveoll4jl53
	 K4ei4rwUEcsDowUj2hVx2U2y9JqQR3+BHlXVuZEFcqBOYQxanfnSPgpiiB7YDiU9Nnwgv
	 IwkdHjgtRozuYNSiSCg47EEZQF85gymqpR0gtgKSsa1YHPs/XL0OB2xUEnPmmDZNNM+8H
	 0nXhjHc3XYEUE6IGWiZCJIO6VZPsI27D8mdun5tlsC0+sH+IWa2ZgXRxBmxluiiFpec+T
	 Yk0e3ASNjdkfCYMU7nUogRuGXnv6DKjGUZMy3WPCMoHgXr0uOld2Hz0V+ny3vBcKK0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223936;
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
	bh=x0Oe/RepLIGzAKkNAC5ruRRytQNIho9yl6VlT+vJVbQ=;
	b=n3fZxUbwTZwF72xRZcmwiCdDHfBdqHnxKtHnzCS6aHXSuOIX0waR3RxgKVnY/HirKgB/
	 C4VFCEP/CFqjA6YR/KwR0nm7Gtv+X31YpTFXoWJZqVqUk5PJPP6dXfYoxn/mBlv9Cd+9L
	 cfuSOnnUrdrHwhm/nPK3DCjq0bcoAng61SQuq9b6WokXaKfNhztazo3+BzwkxfBqvu4ei
	 9DaytLT+vN7VMZ4j/Nw2EUxlllib860zdYHlgRzCQ/1lU7AE1Wkp/kqPy+XI+YGk8fUL9
	 yzowWuimHK4n5dJwg2fqzIP4iOQUr3CtTtiALtYpzmPFrpFKhSKmZ/AJEG32Zj58yiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XZ3wyVlq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.65
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011065.outbound.protection.outlook.com [52.101.52.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B8E606A323
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 15:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B8E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XZ3wyVlq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BPCmrsqYbLndonrRud4ESZC+hVPO8tl+SNTwXNJqSbxZu5gfKKkQyHR4cyFLI+qUMK4Ola2H5YskG06LY/C5QObNc7aainSGicjhyKCnalYOxEXSIqsE9xdGolVQ2uFM9/6YfhK0IsCvALA1DBHscEEVI7VxC4aqLjGDblRuvpeAVhik71tXwTPLpBZNoTnW+Sx+VlmpAiKiCDHD8G7d3ZsPYN/EJYTalTPagNYM/s5bYHjlNEZFx6ADwdnf8UlwCJxjjCFneULZM5LrNvWfGWAe35bmR9jEzKkrzyWs4eomhOToyhS1G4D+NLYIachuavfTMIgbzWbpg/13YtMpvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x0Oe/RepLIGzAKkNAC5ruRRytQNIho9yl6VlT+vJVbQ=;
 b=cL3FrMk6IVkSWTYP1xxN9VEvnO92dqCN6DeGj4ujmpsHJGKXEt9fF9o3aw5fKE2LWeG4fp6TdA33AeCnnDkRLGeFVzRMzUFSo0CxEP9BVgJ2h0dTIHg/9UAQ8gd8mYbZSQzGEpOydy7lLJZ+oM/ziT2hk62fv3/aBWJ4junDRs1mS32Tij24rfPVqrTL5N8YDJhbfgXaRX1gAJRkEbHJa9f0csvsLoplDR0/gglzsz2VB9FqSQLRwnGSGKTnAhX193pRGiLWkt8VPW4FsSLOUXNZ6SQUXkAMUVee7e91Jp2fA81oxnVDsKyN6c5hT+/6O675tC79OY1eqNmw8JHpWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x0Oe/RepLIGzAKkNAC5ruRRytQNIho9yl6VlT+vJVbQ=;
 b=XZ3wyVlq4ligAzw3a73S+XEIwhnhxDOMAZBkoqy5bwlzFQTfH7kwqMGb4/7Ti1gKwON27i4M8v6oOx1BYNzGzvssYU2asnEw341XMp7aoM1aC0RA8K0NqTg7jMwjXYjDKrg8anWn1e6JOj1nvU+9Uhm/SU5OK0HLCfANyEnGpeWtV9VpUYUUZR+ME2+iuNvacKnoSpelEf0BZz7LzycLt21Y2EG3lmbhAYWoS+NuC+YHNNBGlC5uAf6nvVizqUwSkUX50dLtvqe3j4X581+tsCE7S0vHqnJ8U5DFkVQVsve/am00EKF2qSddJD+lj1oMZwl3j2ec42tLSkHbCVq84g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by MN2PR12MB4143.namprd12.prod.outlook.com (2603:10b6:208:1d0::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:05:32 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:05:32 +0000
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
Subject: [PATCH net-next v24 12/14] virtio_net: Add support for IPv6 ethtool steering
Date: Wed,  2 Dec 2026 17:05:00 +0200
Message-ID: <20261202150502.3350030-13-shshitrit@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BL0PR12MB5505:EE_|MN2PR12MB4143:EE_
X-MS-Office365-Filtering-Correlation-Id: a4035d1f-0586-44cb-5135-08df5085b5f2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261022105027099003|261022075727099003|261021133027099003|261022115727099003|261021121427099003|261021123027099003|261021130227099003|261021135927099003|261026140227099003|261026135527099003|261022113327099003|261026121527099003|261026130827099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	YctYqao1x7SAF64ZMViKIAe3Ps21SxQ2WVtS4dP8ZiqDuAfGxww6BbSdhmvdCIuV6TCb7DcbZ6MEWj1LlVRlhKx0tLA84LZ0NFdewRrwRzSpvVRCkLXxcCL8HYtkE1Dx0fqYO4uGMhFEpdxyZTDfSmkU+W9Ano9r0lLqRCYKWdWB+jDcxrG1PkCqdXbPeZ7ZIqECTEFhe5oHq2OaLB4zT90m9nvrEPVIb9Db2KMPvlH3MyEvkgajAjGiWkzS4pl8aJcNgrFphl78Oy+wgYtthCxly6HLL6cLyGAMwjgwlw2zhLl6B8sSsH/zzvuK53D5Pnhx+nZi4FXSyPKzGzTkDSjz5VW5VcUs3ZqOGdTsjPub/BaE36mILzBMmsDZ3CUqfb0Z1CyWnT8d6Lx+d+yJz5AxYgfNJyclg5wyMBRytYmbV3pmwashOhMqRAgpHmMMEMMaR4WFwpk02ZKLhNtdT/MPD2vDHVY7TjHD9TO9HqVxXSuUJpvLi51i+IllAcDXblLCnKHRC+/BnJ+yejmpFzvVYATpWqVBYJg1S5gT0r7HBQ4AibhydB23r4WoMO2NxRgJpgS1S4OfG/hi6h8peYE3SEzExvfb8pXmCX5sHNfSXSCndH6y3KBiX+B9Ai2tOm2v7FgKuD/6RXC9osqdcjN8Z924iCUXtyf4kQMXwVk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021133027099003)(261022115727099003)(261021121427099003)(261021123027099003)(261021130227099003)(261021135927099003)(261026140227099003)(261026135527099003)(261022113327099003)(261026121527099003)(261026130827099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dN2leZzIb2AFnS4pElnLPVXXHbzxIewsVZu9ttLTM1bjMeziGkjBmpl++SLO?=
 =?us-ascii?Q?OdOC909y4QJ+QNh76lSyfr2W6eCBBbol4pljszWTt1onIxRmjLkftJ/yvyvi?=
 =?us-ascii?Q?O5FggsBniOIuK3piYU04UopKxAlNInlLdXIMA3gWn3G1nSDfC6IJ05sUMAHL?=
 =?us-ascii?Q?BVlM1rn34YRtVmlpSxyurzIGzq7Mn/BEEhtXBSwAfJzGTlpgVrfYZLOhdyT2?=
 =?us-ascii?Q?RCDInzmpySVqDD4FfwIl0reFddEU0+zgBS2YC9ZYWSVZtwuMkF6lW/cQ/CWz?=
 =?us-ascii?Q?OYaKsfQ5Ou+Wz4c8V13DKP4FIHDakZ6FLSVhhVpWupV13nbd4/QZJzFW66fJ?=
 =?us-ascii?Q?0i15DB5iZucgP+NX+toxcCYZWg/0JeKbz8NJLYEEHtWeW1nhvanTb63fckx8?=
 =?us-ascii?Q?+chlG8U8BW4jNT4FqDd37JV/syO7wAXpgOeT6MZbQB0sZHTGa27hFkoQCNgt?=
 =?us-ascii?Q?Qb9CEokErxKaRvJ0Y1IBSfhzGVTG0H2ABywAu1F1BXYs1libDbEv3mAt4ibY?=
 =?us-ascii?Q?ekYFGb6D3Biuo/vN/bnZkE+aE9QirMTd2gsmghyN7ZuWnKDTUPpSusOgg8G8?=
 =?us-ascii?Q?V7RlULqJ/mocgxF4OVX5/jwry4jTegIDQpsjEry53UaWmWtEgxy+7eGdy8d3?=
 =?us-ascii?Q?h6MMubvnMUVqFUDEq2WjaLtPg6hvKrStl26bXVaPfnq14fxKB6CVHtW8RPWt?=
 =?us-ascii?Q?L+5X4eGl6MQcA0qRphXgbDEnNBwripJ+X9cGqbhe4RmOHR+iGob+opVDnNQj?=
 =?us-ascii?Q?L6PdomQZYf6sbpjKHtKiEpeA25oKLYot2dBz0HeWR0wjOMvA76oHPHOJqcJu?=
 =?us-ascii?Q?rJ0ODQ1FY1LMdVd/+FI8JZrF07DSoiNiOJdEbaFwSL49G+1OpSJHBxAQaKdx?=
 =?us-ascii?Q?H6qbo6MmwoCAYxjid+HYgVOQBnQLNw4FRVfcgnBMK7TVgBCqq6e/rRhUtch2?=
 =?us-ascii?Q?vcs0HoD8DbHXN9x3NEQ661oBvw80JAG6A9KVtDBeMb5h5+75paojVkoLg8PG?=
 =?us-ascii?Q?gUWrZ+7qdmkhQ6xs0c6sU0upJdHljdGDUqLjYibs79xN5m22BCCMwz3Og27t?=
 =?us-ascii?Q?PdDWim7b9FYyq8ejOQz4rUFSqBT60D+UeCLthc+KuBlry+F7UqnhaZn8RjPK?=
 =?us-ascii?Q?xS1QyLJnnaYIvfqSGnt/rT3rC4A+qASssP99hzExqJ/QtsSiJRoF4kLBFwMV?=
 =?us-ascii?Q?7jjJE2lAJOFic77HdtE1t5oaFVB6fCGBi7SqWDPjFhFuq+JYJPrkCWbLCYDU?=
 =?us-ascii?Q?pAG/QBW3qmym5A4Jsxide7nOZkscbokEfJDYdFHs6unR7kDqTwlIBO1g/CB7?=
 =?us-ascii?Q?YBlKj0A/sl849boaCoSHcNh65DAl5JYa7sXNyHLTrD3ThFoecCK2EZJiDvrh?=
 =?us-ascii?Q?Jib9clwTWYv2PH3JKi5GKgRIDXRPijpxe3ocTuw47HRFTFl4eZqNnOIEtQpG?=
 =?us-ascii?Q?PIjYBu+Kf4MRJs46HbNSAwQlERBgVRmpfVigmRdonVyEjDkp8hrWgFFz3YIM?=
 =?us-ascii?Q?oe3IInMm0qUxyuDJPDx6o9g4aMY7LxzDJZ2+ohz8b1oaQm6nDEjOtbB0MBfL?=
 =?us-ascii?Q?yV5jH4rKtXyW2XglQ7AnfVTq3CfHUdwX6NPktyK/pi5aNIyN859DcEQFMPRE?=
 =?us-ascii?Q?9mqoJMjQ7NvLErD8MbfWm0eufYPAxNXQ8FcelRL09kOlynY7QfOSXoxlBmoc?=
 =?us-ascii?Q?wMrl+0GoZE18a0VJhpy2CIFJc1N1/+vL762WeUT+tqRa86UFPpvwJdzOYZJN?=
 =?us-ascii?Q?CCBeV5ArBQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a4035d1f-0586-44cb-5135-08df5085b5f2
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:05:32.4243
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OE30vzTL7RPeRu3W7oOBjVhIKfN5mVeWZQebgHHX0pqEu95dmpZl4Thljg8bR8Pgr3TkxnCEmdQ1CQGXBO5JXA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4143

From: Daniel Jurgens <danielj@nvidia.com>

Implement support for IPV6_USER_FLOW type rules.

Example:
$ ethtool -U ens9 flow-type ip6 src-ip fe80::2 dst-ip fe80::4 action 3
Added rule with ID 0

The example rule will forward packets with the specified source and
destination IP addresses to RX ring 3.

Signed-off-by: Daniel Jurgens <danielj@nvidia.com>
Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
Reviewed-by: Parav Pandit <parav@nvidia.com>
Reviewed-by: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
---
 drivers/net/virtio_net.c | 108 ++++++++++++++++++++++++++++++++++-----
 1 file changed, 96 insertions(+), 12 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 8456ae3010200..814576383514e 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -5913,6 +5913,37 @@ static bool validate_ip4_mask(const struct virtnet_ff *ff,
 	return true;
 }
 
+static bool validate_ip6_mask(const struct virtnet_ff *ff,
+			      const struct virtio_net_ff_selector *sel,
+			      const struct virtio_net_ff_selector *sel_cap)
+{
+	bool partial_mask = !!(sel_cap->flags & VIRTIO_NET_FF_MASK_F_PARTIAL_MASK);
+	struct in6_addr tmp;
+	struct ipv6hdr *cap, *mask;
+
+	cap = (struct ipv6hdr *)&sel_cap->mask;
+	mask = (struct ipv6hdr *)&sel->mask;
+
+	tmp = get_unaligned(&mask->saddr);
+	if (!ipv6_addr_any(&tmp) &&
+	    !check_mask_vs_cap(&mask->saddr, &cap->saddr,
+			       sizeof(cap->saddr), partial_mask))
+		return false;
+
+	tmp = get_unaligned(&mask->daddr);
+	if (!ipv6_addr_any(&tmp) &&
+	    !check_mask_vs_cap(&mask->daddr, &cap->daddr,
+			       sizeof(cap->daddr), partial_mask))
+		return false;
+
+	if (mask->nexthdr &&
+	    !check_mask_vs_cap(&mask->nexthdr, &cap->nexthdr,
+			       sizeof(cap->nexthdr), partial_mask))
+		return false;
+
+	return true;
+}
+
 static bool validate_mask(const struct virtnet_ff *ff,
 			  const struct virtio_net_ff_selector *sel)
 {
@@ -5927,6 +5958,9 @@ static bool validate_mask(const struct virtnet_ff *ff,
 
 	case VIRTIO_NET_FF_MASK_TYPE_IPV4:
 		return validate_ip4_mask(ff, sel, sel_cap);
+
+	case VIRTIO_NET_FF_MASK_TYPE_IPV6:
+		return validate_ip6_mask(ff, sel, sel_cap);
 	}
 
 	return false;
@@ -5954,11 +5988,37 @@ static void parse_ip4(struct iphdr *mask, struct iphdr *key,
 	}
 }
 
+static void parse_ip6(struct ipv6hdr *mask, struct ipv6hdr *key,
+		      const struct ethtool_rx_flow_spec *fs)
+{
+	const struct ethtool_usrip6_spec *l3_mask = &fs->m_u.usr_ip6_spec;
+	const struct ethtool_usrip6_spec *l3_val  = &fs->h_u.usr_ip6_spec;
+
+	if (!ipv6_addr_any((struct in6_addr *)l3_mask->ip6src)) {
+		put_unaligned(*(const struct in6_addr *)l3_mask->ip6src,
+			      &mask->saddr);
+		put_unaligned(*(const struct in6_addr *)l3_val->ip6src,
+			      &key->saddr);
+	}
+
+	if (!ipv6_addr_any((struct in6_addr *)l3_mask->ip6dst)) {
+		put_unaligned(*(const struct in6_addr *)l3_mask->ip6dst,
+			      &mask->daddr);
+		put_unaligned(*(const struct in6_addr *)l3_val->ip6dst,
+			      &key->daddr);
+	}
+}
+
 static bool has_ipv4(u32 flow_type)
 {
 	return flow_type == IP_USER_FLOW;
 }
 
+static bool has_ipv6(u32 flow_type)
+{
+	return flow_type == IPV6_USER_FLOW;
+}
+
 static int setup_classifier(struct virtnet_ff *ff,
 			    struct virtnet_classifier **c)
 {
@@ -6096,6 +6156,7 @@ static bool supported_flow_type(const struct ethtool_rx_flow_spec *fs)
 	switch (fs->flow_type) {
 	case ETHER_FLOW:
 	case IP_USER_FLOW:
+	case IPV6_USER_FLOW:
 		return true;
 	}
 
@@ -6146,6 +6207,8 @@ static void calculate_flow_sizes(struct ethtool_rx_flow_spec *fs,
 		++(*num_hdrs);
 		if (has_ipv4(fs->flow_type))
 			size += sizeof(struct iphdr);
+		else if (has_ipv6(fs->flow_type))
+			size += sizeof(struct ipv6hdr);
 	}
 
 	BUG_ON(size > 0xff);
@@ -6173,7 +6236,10 @@ static void setup_eth_hdr_key_mask(struct virtio_net_ff_selector *selector,
 
 	if (num_hdrs > 1) {
 		eth_m->h_proto = cpu_to_be16(0xffff);
-		eth_k->h_proto = cpu_to_be16(ETH_P_IP);
+		if (has_ipv4(fs->flow_type))
+			eth_k->h_proto = cpu_to_be16(ETH_P_IP);
+		else
+			eth_k->h_proto = cpu_to_be16(ETH_P_IPV6);
 	} else {
 		memcpy(eth_m, &fs->m_u.ether_spec, sizeof(*eth_m));
 		memcpy(eth_k, &fs->h_u.ether_spec, sizeof(*eth_k));
@@ -6184,21 +6250,39 @@ static int setup_ip_key_mask(struct virtio_net_ff_selector *selector,
 			     u8 *key,
 			     const struct ethtool_rx_flow_spec *fs)
 {
+	struct ipv6hdr *v6_m = (struct ipv6hdr *)&selector->mask;
 	struct iphdr *v4_m = (struct iphdr *)&selector->mask;
+	struct ipv6hdr *v6_k = (struct ipv6hdr *)key;
 	struct iphdr *v4_k = (struct iphdr *)key;
 
-	selector->type = VIRTIO_NET_FF_MASK_TYPE_IPV4;
-	selector->length = sizeof(struct iphdr);
+	if (has_ipv6(fs->flow_type)) {
+		selector->type = VIRTIO_NET_FF_MASK_TYPE_IPV6;
+		selector->length = sizeof(struct ipv6hdr);
+
+		/* exclude tclass, it's not exposed directly in struct ipv6hdr */
+		if (fs->h_u.usr_ip6_spec.l4_4_bytes ||
+		    fs->m_u.usr_ip6_spec.l4_4_bytes ||
+		    fs->h_u.usr_ip6_spec.tclass ||
+		    fs->m_u.usr_ip6_spec.tclass ||
+		    fs->h_u.usr_ip6_spec.l4_proto ||
+		    fs->m_u.usr_ip6_spec.l4_proto)
+			return -EINVAL;
 
-	if (fs->h_u.usr_ip4_spec.l4_4_bytes ||
-	    fs->h_u.usr_ip4_spec.ip_ver != ETH_RX_NFC_IP4 ||
-	    fs->m_u.usr_ip4_spec.l4_4_bytes ||
-	    fs->m_u.usr_ip4_spec.ip_ver ||
-	    fs->h_u.usr_ip4_spec.proto ||
-	    fs->m_u.usr_ip4_spec.proto)
-		return -EINVAL;
+		parse_ip6(v6_m, v6_k, fs);
+	} else {
+		selector->type = VIRTIO_NET_FF_MASK_TYPE_IPV4;
+		selector->length = sizeof(struct iphdr);
+
+		if (fs->h_u.usr_ip4_spec.l4_4_bytes ||
+		    fs->h_u.usr_ip4_spec.ip_ver != ETH_RX_NFC_IP4 ||
+		    fs->m_u.usr_ip4_spec.l4_4_bytes ||
+		    fs->m_u.usr_ip4_spec.ip_ver ||
+		    fs->h_u.usr_ip4_spec.proto ||
+		    fs->m_u.usr_ip4_spec.proto)
+			return -EINVAL;
 
-	parse_ip4(v4_m, v4_k, fs);
+		parse_ip4(v4_m, v4_k, fs);
+	}
 
 	return 0;
 }
@@ -6271,7 +6355,7 @@ static int build_and_insert(struct virtnet_ff *ff,
 
 	setup_eth_hdr_key_mask(selector, key, fs, num_hdrs);
 
-	if (has_ipv4(fs->flow_type)) {
+	if (has_ipv4(fs->flow_type) || has_ipv6(fs->flow_type)) {
 		selector = next_selector(selector);
 
 		err = setup_ip_key_mask(selector, key + sizeof(struct ethhdr), fs);
-- 
2.49.0

