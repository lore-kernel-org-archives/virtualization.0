Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223926;
	b=f/fPeE7fEZlFGZONYUdsdUNxdhs7HHoLSdpwbnRzfjzPwho1TVduEW+ahEfMbawxxgxv
	 UMUmvURnp7gss6zbYPjfldp6nD4I+weggLsWzxbwbJlwvz956vs+lkAqzbEmUHf6ahzGT
	 3g7dyLuBoXGZKMr3dfAzc7hXWV96AisJDon5Rfbqsuod/atzrlGUglw0QVFB0z1E1yzCM
	 VBJfaF7P7FRg8bVttgxtgoIYraJoaFhLF/P40W9xr826y+Ek+pfeGFQ7J5J4MHNQVbEJT
	 sbQOubNhacdrgf5fywx94y508mvK59xejrjMBmqbEmzxXMazjKpt4qk1ZdPi8RlCxmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223926;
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
	bh=PFNILXNqrhjzWqWLmMivkkif9QPGcUuuPLo4L1UzTU8=;
	b=Zb3UwG80UwhULKu7PJI9eVH+3XhaiVO0pxpPlEmjp5+ubBzbG3mvEDfSZdh9tgf/YYQc
	 +aQtZmwQ9seqsbk4+x5wvDFTMNAElUgFSqUxAqexEDTJ4895KOn9X9q+PdpbzvG0fh9Np
	 t/TO7kHvx1Zs+ckZdlLzgv/z85TzvJ+KyErRo+Ev+8ov2h+TDFjYot6JDpMh9Y/h7bcr6
	 zMj6hbFewRlrkbw6oTVGoQlAA0s/zLdnRQelKIJkeJk3CAqa1O5M1NknA2qxHiAHQEGUY
	 09s1m33nR0E1h3WtVRwEx2oFDDN8TafKAvh8efXbPth2SvzQWoUInkgDNW5sNtTlUhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="LdQ/Bg/V";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.13
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013013.outbound.protection.outlook.com [40.93.196.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5965606A337
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 15:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5965606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LdQ/Bg/V
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PtYOKhx1pAq904WdSQ027xPW3WjaqUknRF5PyPpCzRWInhzR0HkpWz7PxIZKcudbLG9UxO0K9Ps9P3RnZn5/Y6cGAHg7X+MKN7Fcr2LA+usMrUV7Agf1I0Nh6jlfP9tiPK2zBdI5M/7CTtrCSWFPvHDmGx4N5BLDHlvWEmJBta0SlsTs2koZ1oLa/DsOmS3dNgqnDC64U6ABvsftR20NWbXsJsXZ43/divfGS4u/Swp1HJ4h++GRwOzQa55EY2EwToI885qA/W5sCMRs7envhwqVyJVanhg5JYjlme83uV5mHtg5S06J00niXJ8JPeEsk/7pLR94piOPU/FvJ0kCxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PFNILXNqrhjzWqWLmMivkkif9QPGcUuuPLo4L1UzTU8=;
 b=EytsmD4pkNwhbb+Dn0d2vnXXv2GdW5R66ImMMeGRls3nv4W24xGvas+RqDnE/rJUHD3IsrhIw3z/PT7sMDSR8pBblKD7acCQVYw+SjaLnLZNMy1o79sDgRUSqgp8JfSNvxFLQZgmBb4QVk5DZveiXYJNQ8Ht2AFdU4+wHXvYJCfLs8DoWmP3chZrf09bdJ4InqCBsdpkXO/mlcxbl9bwECYfu7D7o7be+Y84+ABlCn+C480yI8OmmbgRULp0lBu3uFjAq4/THsW89DZAiSjzWrE6lx0YomRF8QPq0qT7XK0Tu/zt3t6AKOmT6jsPkDFSblqVHDZmrs+TJylkAR75cw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PFNILXNqrhjzWqWLmMivkkif9QPGcUuuPLo4L1UzTU8=;
 b=LdQ/Bg/VIB+I8yhrY5JUY7txKDTaddWTPwHHdX5LjdP6lAjkpoyb+y7vw9tCESJiwGefnQWDebUCyzH/Ygf24N2Bnib6qc3/oTJT+uFXXB6zUglYFbuYuYs12Kx0yl55XHlN/fwXffLSovpb1gjb6HpX6Dgl9bauYORe1J2/Mp48U3IOXTIv6sAu0kk5EB3URToHnokp+8weVP2VYt8qCdzcCs6K8ud1g9LxUawPjXGbBZgdJx2IGM4pUzxWO7dDQselmKlt3R0TvDxMriMANxqfe24WN2a27D70gnutRk+R78VGE0OBDlgW56prOZrali/8tUHn5dy57e7P+OjlBA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by MN2PR12MB4143.namprd12.prod.outlook.com (2603:10b6:208:1d0::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:05:22 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:05:22 +0000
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
Subject: [PATCH net-next v24 08/14] ethtool: Introduce ethtool_flow_type_mask()
Date: Wed,  2 Dec 2026 17:04:56 +0200
Message-ID: <20261202150502.3350030-9-shshitrit@nvidia.com>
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
X-MS-Office365-Filtering-Correlation-Id: 4a926336-4943-4c2f-f314-08df5085afc6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	KYt4GHhpHw4XhAWpkYDvSmbJSQCO0kh5ayyqVXpoq/KItpk+FzdSNYCaoSbvJdEV/FpC3srR1A3mgtE7hd2Z52zOu9oqiwh6OleLIzTk0tXG4Z2V5iY5PSY2JBhs5rqYMOWV7+VtvElPLSNiz+ByKsRQkf/6aBU6Qyty0NjTzeAOvMrqT6njVXsTM7xBp3GZmFtigsZlJbf+RPuxLwXlFErg1cKUPTMB67/7huD6ouKrbRYNjJYuwsoksij5u2bauyJM0EBm2THV/La9A+EflpaeYjMRwjepBCsSz3GgemV7a0IRDsamVsYH/U6PCKBcQouaBXxFBF0Da9puS6Y5NxBJCzXz4SNDj9SkQjv2hI7F1lqQ9/yUpKvNjOalvcNLmJNoj8I82gb56FgFds3Pt7K/MCR7tdzetodRXTGsD8W3NIYAXBt4ic0vFPXm/WxlTv1sDzFZTlm6VTydbK/xS7sZcFoFPXYn/I9iwNdJ80YWOZIV6KOw89ei6IOEIKcE83re+MKQGfi9OWFl72pUHOX2/zKcdXbXKEWdFQkfGPdwAwL+VdNOgEogAgPDLWtHIVe1P9/Oqt0v1zGw5S3Thhbo+Fd+kvI7owSS8T2VXLJ910dH+DehiE2D+9WmbQyapDFumxUUUew22NTfwIeDZ+3eQHtn0+Ro+0+fw6s/CfI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/24l7tNo6bu07ykOCIe8fmGCIwn3lrlvLp3hCX5o0lI+Sz9DPXjPQVAZcHkM?=
 =?us-ascii?Q?PmIZq4YeOZ9J0FMB4WOTVc+HBuLUyFaiF+L9uet7uJh/ZCEWZ6xy052rCK4g?=
 =?us-ascii?Q?Yo0+kqteyVgcjPGhtGa5Gi0Ta7vcMlPhjsUVH8vPd4swzcQcBWOkmduu0w+c?=
 =?us-ascii?Q?DEfzzw4HZD3k1b6AN95Lm0aD+f2mwtCZFifE+xV8WCVah2fJYi0FJ9F5OvlA?=
 =?us-ascii?Q?I8Qo+BYqE5eaVBATsefFgqpsF2J7DAIFcmW8/5pDjhFETMja33T+26n+oP1f?=
 =?us-ascii?Q?GfGCEqRhnE1fno/f9+Oh1E7vAo4NQm7pftKitupGDgD+fqXNLr2vUhrYybZX?=
 =?us-ascii?Q?bi3cUHMx1YJdyDS68FmFwf/ZbFLiTsCVQS0aeG5yqCwFYGNn0XT4WNuGhW49?=
 =?us-ascii?Q?mm1alS53JPDT4blUbR0M3BMoNw3co6bfJxy+mlVq5bONbUZS34hv1L4OBkOP?=
 =?us-ascii?Q?mI3dlXmyUSRuBNpfMujDaZOMYX5dAgaOZcXD54OP0hoX1z6Pq5vhRjP135lL?=
 =?us-ascii?Q?vmwIy4PNAcWg3Yat9/YUJMOmg3K9ULFk8CofRPm7xg3rS6sSOjBJIWef9/44?=
 =?us-ascii?Q?+XZ8MraKAXgoScOJeevXPhuoKzu5wIh39UYO9lh1dGJfCYJ3ZU/hwydA+JVT?=
 =?us-ascii?Q?1DzisrBLYryoK7OpiFI+vueF6h/qoNB9R5+EOCQl7/mIS23xtZddswfZQgph?=
 =?us-ascii?Q?EVC2oK0EV2zO0VIwx6JD8ekxTJR8biWXbpVjkrA1QTaTqm9Yp0Cb5hzqV6Yf?=
 =?us-ascii?Q?Tjuwxb9eGgrhtsSoA6MyiEx7rJhFyIgadoyoX+Kw4SsUWv3DoyCG0jqAfI/+?=
 =?us-ascii?Q?2G4vIRfGl4cLkma4HA7F3/i+jUAO+xW8HbAiNhsM054Gj7WjdJaSspQDpuBM?=
 =?us-ascii?Q?fjcbxXiUEYcURLRWyhhAETbSGA5/qTOsIxZYIIhW9nC6DEZUPfNp6iyzTZxj?=
 =?us-ascii?Q?kijd51246uPPM1PxBFuXQx6GL9iM+95atawt3TJ1hovB+54GmYYS9bMkFRdd?=
 =?us-ascii?Q?jbt6/SKZit3jDaMaYlUiWlDZrGfu2JOezoljsK1fvwkz6kIO56lXPxIqaA50?=
 =?us-ascii?Q?21KqLkVhGt31iq4W8oe5yz53LTgVEZhOO2CGWYaR0Cy0rnwtbXMY05d0aM8Z?=
 =?us-ascii?Q?vFs6Kc5DQgn4wcfBecBx9OoTwu/YveCPf0WsY0VwixEHjbm71Q3uzkgu+vEU?=
 =?us-ascii?Q?YVwEGb5eFwH6xP9+1ycPlHgMDZ0tdrimPbMz1v+m6cHc1dJhE7j+x5lwzGeo?=
 =?us-ascii?Q?qD5u890F+WG0ZAJKuM5xmrebHYYavA6PtWNVgt+Gg9WCzjYip4AGoXzQwGOj?=
 =?us-ascii?Q?dah+FPpdvJy6mndIpS+58Ayojz0M2mGiosYfQR32EGZqDLcuo0kG0AVvGyJm?=
 =?us-ascii?Q?BavWZr2Sj883h9+usIozEp4laXEs0F9XO+SqlcF7P+kuKShBOJgPloWY7AkU?=
 =?us-ascii?Q?WhMIHL7pXcpgsKp1BQ1aUdJEGYCqKSq+fnalv17wUF6ZAKyULzkCTaa1ob7O?=
 =?us-ascii?Q?tN9fVxTb+pnyUCd9aFzpy0tVXrS81b0u/VbiZXnrwKwRtzlze6JGHIaq8k7I?=
 =?us-ascii?Q?O/zsBKkzP/ZMbeT1YWtf97k+yL57d7A2WH13gxPWn+eCsfi997QUV+FP0oJ0?=
 =?us-ascii?Q?F6HXdqjiCYa6ghnLcWURVupzuPccoXTEsucNTC2H4TQXoRO4q/ZemDUV9EUn?=
 =?us-ascii?Q?dyEbqBItQdbPesVk0LN9779FbRG5ezk56t/cz5OvzOsrnU1JsxvSC4MvN9xk?=
 =?us-ascii?Q?3Lu4UuajAA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a926336-4943-4c2f-f314-08df5085afc6
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:05:22.1537
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bME5PjgJb0iKLKdixGmPi91rEnM3aPl9ewaYxXFz9RAvUHs9Cd9sZUFxzXlgWzEpq1Q9hemwcixC7vN+QOr0dw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4143

Add a common ethtool_flow_type_mask() helper to mask extension bits
from an ethtool flow type.

Move the helper to include/linux/ethtool.h and convert mlx5e and
mlx5i to use it, removing duplicate implementations.

Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
---
 .../ethernet/mellanox/mlx5/core/en_fs_ethtool.c | 17 ++++++-----------
 .../ethernet/mellanox/mlx5/core/ipoib/ethtool.c |  7 +------
 include/linux/ethtool.h                         |  6 ++++++
 3 files changed, 13 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_fs_ethtool.c b/drivers/net/ethernet/mellanox/mlx5/core/en_fs_ethtool.c
index aecfba7deeb03..7247f6cbdb32d 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_fs_ethtool.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_fs_ethtool.c
@@ -53,11 +53,6 @@ struct mlx5e_ethtool_steering {
 
 static int flow_type_to_traffic_type(u32 flow_type);
 
-static u32 flow_type_mask(u32 flow_type)
-{
-	return flow_type & ~(FLOW_EXT | FLOW_MAC_EXT | FLOW_RSS);
-}
-
 struct mlx5e_ethtool_rule {
 	struct list_head             list;
 	struct ethtool_rx_flow_spec  flow_spec;
@@ -91,7 +86,7 @@ static struct mlx5e_ethtool_table *get_flow_table(struct mlx5e_priv *priv,
 	int table_size;
 	int prio;
 
-	switch (flow_type_mask(fs->flow_type)) {
+	switch (ethtool_flow_type_mask(fs->flow_type)) {
 	case TCP_V4_FLOW:
 	case UDP_V4_FLOW:
 	case TCP_V6_FLOW:
@@ -350,7 +345,7 @@ static int set_flow_attrs(u32 *match_c, u32 *match_v,
 					     outer_headers);
 	void *outer_headers_v = MLX5_ADDR_OF(fte_match_param, match_v,
 					     outer_headers);
-	u32 flow_type = flow_type_mask(fs->flow_type);
+	u32 flow_type = ethtool_flow_type_mask(fs->flow_type);
 
 	switch (flow_type) {
 	case TCP_V4_FLOW:
@@ -435,7 +430,7 @@ static int flow_get_tirn(struct mlx5e_priv *priv,
 		if (!rss)
 			return -ENOENT;
 
-		flow_type = flow_type_mask(fs->flow_type);
+		flow_type = ethtool_flow_type_mask(fs->flow_type);
 		tt = flow_type_to_traffic_type(flow_type);
 		if (tt < 0)
 			return -EINVAL;
@@ -673,7 +668,7 @@ static int validate_flow(struct mlx5e_priv *priv,
 		if (fs->ring_cookie >= priv->channels.params.num_channels)
 			return -EINVAL;
 
-	switch (flow_type_mask(fs->flow_type)) {
+	switch (ethtool_flow_type_mask(fs->flow_type)) {
 	case ETHER_FLOW:
 		num_tuples += validate_ethter(fs);
 		break;
@@ -906,7 +901,7 @@ int mlx5e_ethtool_set_rxfh_fields(struct mlx5e_priv *priv,
 
 	rss_idx = nfc->rss_context;
 
-	flow_type = flow_type_mask(nfc->flow_type);
+	flow_type = ethtool_flow_type_mask(nfc->flow_type);
 	tt = flow_type_to_traffic_type(flow_type);
 	if (tt < 0)
 		return tt;
@@ -951,7 +946,7 @@ int mlx5e_ethtool_get_rxfh_fields(struct mlx5e_priv *priv,
 
 	rss_idx = nfc->rss_context;
 
-	flow_type = flow_type_mask(nfc->flow_type);
+	flow_type = ethtool_flow_type_mask(nfc->flow_type);
 	tt = flow_type_to_traffic_type(flow_type);
 	if (tt < 0)
 		return tt;
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ethtool.c b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ethtool.c
index 01ddc3def9ac0..83eaceddc4375 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ethtool.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ethtool.c
@@ -233,11 +233,6 @@ static int mlx5i_get_link_ksettings(struct net_device *netdev,
 	return 0;
 }
 
-static u32 mlx5i_flow_type_mask(u32 flow_type)
-{
-	return flow_type & ~(FLOW_EXT | FLOW_MAC_EXT | FLOW_RSS);
-}
-
 static int mlx5i_set_rxfh_fields(struct net_device *dev,
 				 const struct ethtool_rxfh_fields *cmd,
 				 struct netlink_ext_ack *extack)
@@ -260,7 +255,7 @@ static int mlx5i_set_rxnfc(struct net_device *dev, struct ethtool_rxnfc *cmd)
 	struct mlx5e_priv *priv = mlx5i_epriv(dev);
 	struct ethtool_rx_flow_spec *fs = &cmd->fs;
 
-	if (mlx5i_flow_type_mask(fs->flow_type) == ETHER_FLOW)
+	if (ethtool_flow_type_mask(fs->flow_type) == ETHER_FLOW)
 		return -EINVAL;
 
 	return mlx5e_ethtool_set_rxnfc(priv, cmd);
diff --git a/include/linux/ethtool.h b/include/linux/ethtool.h
index c3a41fbd5426d..d43c0e8981979 100644
--- a/include/linux/ethtool.h
+++ b/include/linux/ethtool.h
@@ -1577,4 +1577,10 @@ struct ethtool_forced_speed_map {
 
 void
 ethtool_forced_speed_maps_init(struct ethtool_forced_speed_map *maps, u32 size);
+
+static inline u32 ethtool_flow_type_mask(u32 flow_type)
+{
+	return flow_type & ~(FLOW_EXT | FLOW_MAC_EXT | FLOW_RSS);
+}
+
 #endif /* _LINUX_ETHTOOL_H */
-- 
2.49.0

