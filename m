Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223933;
	b=HoSdNMHpTMaOnOFIIGgX5zfzuFvP3+j57fMZF3meIZSs8i6CsHE/9cLGizvrbQZyaq7Q
	 44JcN2JK2dXuvNKJlDbogWUgnkyaodyxF3CMQUFrj2GjrZqPVF76T7essnT2lj97p28Sd
	 kFbL+HU1XALwtzE58YriZjrsohY7WfCzXkTymgpfQoZKT3cD/wktJNoAhXnAOUZqndGJc
	 zQbAJAj0LgudWBUkxPQV9kv+k6vaHRZdFb0d7a49uVDYb3zXfctLZHSQy3SMMR5liKbPK
	 goPIlWNcbLEqfZEpAYtSGUxFdQFZ/k5Y2AgihR22i2dsaxNNAJZ9qa8KSFy+EulvmXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223933;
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
	bh=M+kPn0CSNiPj6C4vWKX9wM19skrPWmgDNvljdSZvBN0=;
	b=PWK6D4MSLlr+Qheafn8qKeJk1Njj6uuZKBdXEuNlI42+/Pc2DEUpcnFiWjsXj3HufPYr
	 AQ2kPEHWo8WlfBry7oS+L5poGg2p6WdN9EWi4m8MndJ1/oq1Oug6i053245Hzbt7oeuYY
	 XMl6yv46/bCQv7rc7M+gB2XDqVvWNceG9MkGsTtG7oYJ/WQLuqTW+WahlR9E1B0hmKAan
	 I+nelCmwA8TfAI+8u2WmijATcEex8npdVlIaJQIVxiqMNFVB+MKiznkghpa0Qb7/2rTrq
	 DTgxpv/YgBh8aEPsC1XpakzL4kt1ZuLCECt2I7QpwhM2ZPC93IPpHmhoNdAratLpo2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qep5rfV4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.44
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012044.outbound.protection.outlook.com [40.107.209.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340F4606A32D
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 15:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340F4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qep5rfV4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qjIXSTpcW0UzGjAjGsTWTvBlpu+ev5KXlHLf0D8l76hGYn/fWWxOh57s909G77XnwS+VPVGSj/dKOfEOJ03YNgaKCc9t7S/GBLKPOx4wNMC1paNZeGk3OjvT+I6DBh4S+cgKq38JxlbOE+tv3ppxr9DQfIbcFwMspZGIqDRP7g4PwAqZ/rhyIzr3kD4zz3XAm2AR1dcghfC/dl5OAabmVu4LBNJUtdLHGvDGnrRzMBoFa76ehbs9SS+Izp+bCJyweTzFBIeCAmg8NT4A3y4u9UGt4dHxPJt6dp9w9juu3Pna+Ae6WCf8mcpCPEzKzDpqm3IdkHqhIF3UufLhtNnpRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M+kPn0CSNiPj6C4vWKX9wM19skrPWmgDNvljdSZvBN0=;
 b=FF/B9Cxx1a0AGGFy/mUnmZZ9UfI8g2J00LGW3mVdYiZ+fXsZOrb9HltpOaI1L3JJ1ztxRPnDYDXnScuqYpqGvM0Qo2pQ58xHXZuzu823Up1qZxaIHTfo4zjZr1U755kypWh3HzbEWxeTpWfhu6xJ6YBxQPx3ET5sNFxqmynsSkJ8UyJuLVShR9hxwNWWdidDKsZzdKPg2PjQbgBbdhvHB70d7hpBXotiHk7nob5WfCjdD4n7GwaAdV8S7UqyR8mMzlzHVgRPGejtunPHOVTz3mZ47m5y14phNkBbdD+sitr2MtMnn7ZLG2NjYRJjspegWNeSm8IPFGOpKtc2J85p7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M+kPn0CSNiPj6C4vWKX9wM19skrPWmgDNvljdSZvBN0=;
 b=qep5rfV4085pK8D+KDEYuk5GkiDl7R+2op811RpYNiUHEwTf9O13fgBcRwJZDFrGbeAiYITYyyIIxe4o0lYpmEarZ/4RGBljxPyiWhUSTKRn7Xs/flcVIrn0XjXZ60q+Qn3Fz1dZdfUs0mzOfoZNmpj388k2cpQ26N82UgQWdr30KDvFMi+HfVPWdx2UxEchYNY/4F/VkxA7L3oqUUAr2QbPczWwBYrJpGCWM/MRIOClBsYTROPsg0ySb/r4V/DeW54i1YxWR8yIptO+Xu8FZBK8vYLgvfQK9B3PJ9al/1d96YgqMtqHH0Rrx0y131FxYpJdYI4+5jH3Nyen3aOseA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by MN2PR12MB4143.namprd12.prod.outlook.com (2603:10b6:208:1d0::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:05:29 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:05:29 +0000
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
Subject: [PATCH net-next v24 11/14] virtio_net: Implement IPv4 ethtool flow rules
Date: Wed,  2 Dec 2026 17:04:59 +0200
Message-ID: <20261202150502.3350030-12-shshitrit@nvidia.com>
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
X-MS-Office365-Filtering-Correlation-Id: ae8a3780-3c37-4bd3-3d19-08df5085b46d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261022105027099003|261022075727099003|261021133027099003|261022115727099003|261021121427099003|261021123027099003|261021130227099003|261021135927099003|261026140227099003|261026135527099003|261022113327099003|261026121527099003|261026130827099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	gguifrCo1aTWF0GxdhYuLw+btWogV51N/hp7aVN6LjPxWHJo7NelLtkJ14GJnAxWKhXNckptqRqZ6OdoUrt0NlvRh/5xAmtoqdKS5CoBlGSEYCam++idyBIwCJtG79ik7PGPBbeWLSXwK5xX+vatr7yZioJTfsVIhDOCKQJcIGoI3R8AU5U1NB52JWLr2Bz27v/lggMrliqk3UAyCwNMXtYg7UiHLR4rE4SG8kwZYUZDQPkwyc55wA0OhG1qdbkeqPRIYb70jZ/HDE3GbzSTvYTnDUYkJsFgWnbwMxtyzgY+/kMeUmVL9tG3c9CbjwWA3bmg8bt+wgI2fQ+61PHchCUff5koLQN+or6lBTmZdDu2/Sy7BJ+kK1E2WJGxPIwAhdOhUtNEPASTfFlw6nmDzwpbuZ7D9/o4WkSqgATzl81/yUkn5yPRtVXqitgPS1751dRfyr5gsYjAOYuHSAok/PWMNAYWvbkslhoDhitUoWxvfsjmm5SQhZWFV1MqCO6EeQMo4glo08xGY65X0phLunbl++ZzzyX6whPdtz/b22Rt+/kDyGkj9pI/pHj8VFQujuuUQT69+/l7t4H5k6hJ8RK1FqpbHPhLgAPhy9vxltZVe6DdsNuxkhC2a3+zBgzxnn2gbJseVy4eMUQwXmSki2bUWbeo+jEZO3rbXeUWSvY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021133027099003)(261022115727099003)(261021121427099003)(261021123027099003)(261021130227099003)(261021135927099003)(261026140227099003)(261026135527099003)(261022113327099003)(261026121527099003)(261026130827099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HXz2vQtsbq7xKHa+g+LHcJo1t80A13cGtT3NAvJz/gG5BUihGLArrjUxO2v0?=
 =?us-ascii?Q?9NLnUtmBCF8yHmz1R5bRrt1SVy/q5uCtw4Im5PuKXNzuBlJZwHL4xHKqvkZd?=
 =?us-ascii?Q?/oe6DraXiUfMP4//ip+a4CyRbOIRhVw9TzJ+ZbaZxvZXVku5zCXGvLsPppaC?=
 =?us-ascii?Q?Nf893V8/9NrPYlvkYlEihuK6dT/Tjvx9BlQrjwBETeAc46kmWMTPJWNeZpee?=
 =?us-ascii?Q?a6T8+JVIkFPuSZIslZK3LVqRlGoHmPpSaAcjeCDS+Z7Ts6BuEYVXDePzUdj1?=
 =?us-ascii?Q?SymZqTatodinV3B0f0GMS55umGk/AUGBoE/SNwE5EYfxP9wh7qvzap8bi7BG?=
 =?us-ascii?Q?y1mqWxAfHSIIxviGU7MEsp0FMUM+2ioDyGpiH6BaWXFxQZIx5s//hfawBzYc?=
 =?us-ascii?Q?DmkH5KR7k1aetwUvZpzdFgLVEhmUpvNNKNsgZk1aAXfsyK19u3MacOFjA6Me?=
 =?us-ascii?Q?oc0zwiOFHR9t6BEfpyTZYFilOE9j5SuZeSP/8Licj2zTHvn00x7HvCh+u8f9?=
 =?us-ascii?Q?397QLwhgtMR9OJqRjWZpUaRE+OY4pIL4B4QiemuDJXF3tqKeOydxefLgdMai?=
 =?us-ascii?Q?Zv5IWyu6rOcZsxAmKW9OtpOHzRJNnV95fmv9xaJgiUzpBJmJELW3BLscfhK1?=
 =?us-ascii?Q?u40CS5c4oat2GBEw/gg1HADxJC4YFdwqQs46lnlUZRfDvOCRfZgoNdrbFrO1?=
 =?us-ascii?Q?I/aG4e3huYvxd6Ksx75dlWZoD0FJxAg5PJJNKbHFS7a2y6R8QRYLXPVLzJnN?=
 =?us-ascii?Q?scM7nMZcnAOtx5qvSoizsdXfHdLrWskotCHq9bb0PJz0RNP6YbAifx3XdDC0?=
 =?us-ascii?Q?SCLYteEmTVQ4oNgnQOnnE/nMOP0MQZNWXFFBmkpHnbcN+h7vAayhun8ayDTD?=
 =?us-ascii?Q?8zM9B58KceI6LNAssDbENsPmEFSIRt+9oxe+JCx/dWsYBXVN6vQWstlWvZyR?=
 =?us-ascii?Q?UBpzspLawCuawjhPrVIX/1f95eR1tGTGke8MH2yv2ouwgU5WeBvQtNUk1FKP?=
 =?us-ascii?Q?PP9oyOLyeoOULNYUeHuwVbUrcLBLte8Ghpl5IbpOVdlN610u1mbPhBVFWRNM?=
 =?us-ascii?Q?+CSAA7Vq6pFKAjA1/BHhv4tRLOrCIVGnpAjzJq8whmlua7SJUFX5Qf9p4Txt?=
 =?us-ascii?Q?1mZOnjgfhmLvHow8sKJ4MAopwCSOmcmb33ccbdp7mWK4bSQCDcnv2aHIe5DF?=
 =?us-ascii?Q?BxzIuoA6ToffgZDYenUFRnCnfGBz3PsAFgF8A5fdIBX+RWeBWg6XTQhIF9HU?=
 =?us-ascii?Q?l89X4NvGs2ww4rRuhcs5i4vZ+PPZAstu7k5Z9pp6rH+uj8Yizjw5dUeIUSCO?=
 =?us-ascii?Q?R3FHW8VJk5W7CvzyfbOHwE99xBFH4QfxOZLG93073PKU0Z6om3rOcVJ2KbxY?=
 =?us-ascii?Q?rFyMj4zIwy2pCC3JrbIyDsPoPiI5+cgRBicEM98wNry7iBz0Yo+Ml4oMDUyX?=
 =?us-ascii?Q?c2NEvgvZBZ0F+XzSSOZ5gSS0DWDBduxUQAfLJCc8av0fY3ZnJUaYfauR7SuR?=
 =?us-ascii?Q?Y1UyTpb8dD1FQJIgK6NrZqteoVmGYOh8BDqvLBvesaYDi3v33BwQtjOtCuqS?=
 =?us-ascii?Q?yO190bOSM+Cp4DHC5fEYdQ6XL69OPQbCQ3ud6LRPAaqFeJS2a6FX7QN2lhGz?=
 =?us-ascii?Q?DiHILT8C1cyjc7IEJ6j95YRDVhff5A9kZkurWQoTtx/ATgOBKnVOo4IJZ7Pz?=
 =?us-ascii?Q?KpgT8Q2GHy7hfxLynJHLbkU8vxYwlF6J/xHpXcbGI70P62hYJbfPc/q/LiIM?=
 =?us-ascii?Q?a2PLDkcaUg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ae8a3780-3c37-4bd3-3d19-08df5085b46d
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:05:29.8749
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BKUXxrk9VUneHZVHeSTfuYBd4zKtJchs+POilKOfbYHIOg4/vXsdq2NfdHKAzJ9m1tst1EuSApJh/Mt17Sa+Zw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4143

From: Daniel Jurgens <danielj@nvidia.com>

Add support for IP_USER type rules from ethtool.

Example:
$ ethtool -U ens9 flow-type ip4 src-ip 192.168.51.101 action -1
Added rule with ID 1

The example rule will drop packets with the source IP specified.

Signed-off-by: Daniel Jurgens <danielj@nvidia.com>
Reviewed-by: Parav Pandit <parav@nvidia.com>
Reviewed-by: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
---
 drivers/net/virtio_net.c | 129 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 124 insertions(+), 5 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 43c3e6750ad01..8456ae3010200 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -33,6 +33,7 @@
 #include <uapi/linux/virtio_net_ff.h>
 #include <linux/xarray.h>
 #include <linux/refcount.h>
+#include <linux/unaligned.h>
 
 static int napi_weight = NAPI_POLL_WEIGHT;
 module_param(napi_weight, int, 0444);
@@ -5879,6 +5880,39 @@ static bool validate_eth_mask(const struct virtnet_ff *ff,
 	return true;
 }
 
+static bool validate_ip4_mask(const struct virtnet_ff *ff,
+			      const struct virtio_net_ff_selector *sel,
+			      const struct virtio_net_ff_selector *sel_cap)
+{
+	bool partial_mask = !!(sel_cap->flags & VIRTIO_NET_FF_MASK_F_PARTIAL_MASK);
+	struct iphdr *cap, *mask;
+
+	cap = (struct iphdr *)&sel_cap->mask;
+	mask = (struct iphdr *)&sel->mask;
+
+	if (get_unaligned(&mask->saddr) &&
+	    !check_mask_vs_cap(&mask->saddr, &cap->saddr,
+			       sizeof(__be32), partial_mask))
+		return false;
+
+	if (get_unaligned(&mask->daddr) &&
+	    !check_mask_vs_cap(&mask->daddr, &cap->daddr,
+			       sizeof(__be32), partial_mask))
+		return false;
+
+	if (mask->protocol &&
+	    !check_mask_vs_cap(&mask->protocol, &cap->protocol,
+			       sizeof(u8), partial_mask))
+		return false;
+
+	if (mask->tos &&
+	    !check_mask_vs_cap(&mask->tos, &cap->tos,
+			       sizeof(u8), partial_mask))
+		return false;
+
+	return true;
+}
+
 static bool validate_mask(const struct virtnet_ff *ff,
 			  const struct virtio_net_ff_selector *sel)
 {
@@ -5890,11 +5924,41 @@ static bool validate_mask(const struct virtnet_ff *ff,
 	switch (sel->type) {
 	case VIRTIO_NET_FF_MASK_TYPE_ETH:
 		return validate_eth_mask(ff, sel, sel_cap);
+
+	case VIRTIO_NET_FF_MASK_TYPE_IPV4:
+		return validate_ip4_mask(ff, sel, sel_cap);
 	}
 
 	return false;
 }
 
+static void parse_ip4(struct iphdr *mask, struct iphdr *key,
+		      const struct ethtool_rx_flow_spec *fs)
+{
+	const struct ethtool_usrip4_spec *l3_mask = &fs->m_u.usr_ip4_spec;
+	const struct ethtool_usrip4_spec *l3_val  = &fs->h_u.usr_ip4_spec;
+
+	if (l3_mask->ip4src) {
+		put_unaligned(l3_mask->ip4src, &mask->saddr);
+		put_unaligned(l3_val->ip4src, &key->saddr);
+	}
+
+	if (l3_mask->ip4dst) {
+		put_unaligned(l3_mask->ip4dst, &mask->daddr);
+		put_unaligned(l3_val->ip4dst, &key->daddr);
+	}
+
+	if (l3_mask->tos) {
+		mask->tos = l3_mask->tos;
+		key->tos = l3_val->tos;
+	}
+}
+
+static bool has_ipv4(u32 flow_type)
+{
+	return flow_type == IP_USER_FLOW;
+}
+
 static int setup_classifier(struct virtnet_ff *ff,
 			    struct virtnet_classifier **c)
 {
@@ -6031,6 +6095,7 @@ static bool supported_flow_type(const struct ethtool_rx_flow_spec *fs)
 {
 	switch (fs->flow_type) {
 	case ETHER_FLOW:
+	case IP_USER_FLOW:
 		return true;
 	}
 
@@ -6073,8 +6138,18 @@ static void calculate_flow_sizes(struct ethtool_rx_flow_spec *fs,
 				 u8 *key_size, size_t *classifier_size,
 				 int *num_hdrs)
 {
+	size_t size = sizeof(struct ethhdr);
+
 	*num_hdrs = 1;
-	*key_size = sizeof(struct ethhdr);
+
+	if (fs->flow_type != ETHER_FLOW) {
+		++(*num_hdrs);
+		if (has_ipv4(fs->flow_type))
+			size += sizeof(struct iphdr);
+	}
+
+	BUG_ON(size > 0xff);
+	*key_size = size;
 	/*
 	 * The classifier size is the size of the classifier header, a selector
 	 * header for each type of header in the match criteria, and each header
@@ -6087,7 +6162,8 @@ static void calculate_flow_sizes(struct ethtool_rx_flow_spec *fs,
 
 static void setup_eth_hdr_key_mask(struct virtio_net_ff_selector *selector,
 				   u8 *key,
-				   const struct ethtool_rx_flow_spec *fs)
+				   const struct ethtool_rx_flow_spec *fs,
+				   int num_hdrs)
 {
 	struct ethhdr *eth_m = (struct ethhdr *)&selector->mask;
 	struct ethhdr *eth_k = (struct ethhdr *)key;
@@ -6095,8 +6171,36 @@ static void setup_eth_hdr_key_mask(struct virtio_net_ff_selector *selector,
 	selector->type = VIRTIO_NET_FF_MASK_TYPE_ETH;
 	selector->length = sizeof(struct ethhdr);
 
-	memcpy(eth_m, &fs->m_u.ether_spec, sizeof(*eth_m));
-	memcpy(eth_k, &fs->h_u.ether_spec, sizeof(*eth_k));
+	if (num_hdrs > 1) {
+		eth_m->h_proto = cpu_to_be16(0xffff);
+		eth_k->h_proto = cpu_to_be16(ETH_P_IP);
+	} else {
+		memcpy(eth_m, &fs->m_u.ether_spec, sizeof(*eth_m));
+		memcpy(eth_k, &fs->h_u.ether_spec, sizeof(*eth_k));
+	}
+}
+
+static int setup_ip_key_mask(struct virtio_net_ff_selector *selector,
+			     u8 *key,
+			     const struct ethtool_rx_flow_spec *fs)
+{
+	struct iphdr *v4_m = (struct iphdr *)&selector->mask;
+	struct iphdr *v4_k = (struct iphdr *)key;
+
+	selector->type = VIRTIO_NET_FF_MASK_TYPE_IPV4;
+	selector->length = sizeof(struct iphdr);
+
+	if (fs->h_u.usr_ip4_spec.l4_4_bytes ||
+	    fs->h_u.usr_ip4_spec.ip_ver != ETH_RX_NFC_IP4 ||
+	    fs->m_u.usr_ip4_spec.l4_4_bytes ||
+	    fs->m_u.usr_ip4_spec.ip_ver ||
+	    fs->h_u.usr_ip4_spec.proto ||
+	    fs->m_u.usr_ip4_spec.proto)
+		return -EINVAL;
+
+	parse_ip4(v4_m, v4_k, fs);
+
+	return 0;
 }
 
 static int
@@ -6121,6 +6225,13 @@ validate_classifier_selectors(struct virtnet_ff *ff,
 	return 0;
 }
 
+static
+struct virtio_net_ff_selector *next_selector(struct virtio_net_ff_selector *sel)
+{
+	return (void *)sel + sizeof(struct virtio_net_ff_selector) +
+		sel->length;
+}
+
 static int build_and_insert(struct virtnet_ff *ff,
 			    struct virtnet_ethtool_rule *eth_rule)
 {
@@ -6158,7 +6269,15 @@ static int build_and_insert(struct virtnet_ff *ff,
 	classifier->count = num_hdrs;
 	selector = (void *)&classifier->selectors[0];
 
-	setup_eth_hdr_key_mask(selector, key, fs);
+	setup_eth_hdr_key_mask(selector, key, fs, num_hdrs);
+
+	if (has_ipv4(fs->flow_type)) {
+		selector = next_selector(selector);
+
+		err = setup_ip_key_mask(selector, key + sizeof(struct ethhdr), fs);
+		if (err)
+			goto err_classifier;
+	}
 
 	err = validate_classifier_selectors(ff, classifier, num_hdrs);
 	if (err)
-- 
2.49.0

