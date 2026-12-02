Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223923;
	b=YM+aLAGVVZXAqnI4uGN51YNTbxMWrehH48jGhcDgnQ0BpimWyBaOCv1f0eFJq+QGRXYe
	 V74RbfUpCPTiVdDRFshMMNClGB+sA1M+QnzcwWx7zTaliFjxvYiuzlHACyuxE0hszXzC7
	 droQbRBvNQFp8c6eI1rq2lzQgmFXUzlJ5O50haaXI39c8TURIto7COd6CW/WPzhG+Eci9
	 ZrLy8eMO5aJWeAneQoA0PXSIRhuN4KgT50nE+3GFyNy5uePocz3Gzd/A4ZbPV+Fg9aPd4
	 3fShCted4jtx5jyn0Ju3LfsNIcqrmmGpOMn2UTQE+kkL0blN33nNQgXKB97HGHAtbRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223923;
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
	bh=k1+GAxbhmeo8UGzXlRLUi9S6KLrENrqTI6R6XHEsFyw=;
	b=Lljlag98Csm2LksJzRReJU1A9tIRtOgx8oKC41rcXBgbp8tIN5swP5YTZkKz4KXWur5u
	 VCSVPafYQGSyPHnpYBMr7nr8mATUXaX68niy08lUGTkzjuD1+x8sWfK7WncQuL0heAUCF
	 rs/93q2ISljZhZfHI93Tn4ltDuk7lrc+3hWGwM6w+evBRH+lMgGMhA76FVLo2cB0zrTtB
	 EYUe1Qya7sKYa1LWBGqAKnrJeB/LUFrvJfISP1TiBGIZRDkg3MoxTuOj2+O/m1T8LbiMU
	 eKkJPX3fEHkm309zkoa3A6R12wPHpalaff/xOLNtmuadS5HAE8l2d+t4Ty9jr0TWJUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GLWJCK4u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.13
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013013.outbound.protection.outlook.com [40.93.196.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6DD606A68A
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 15:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D6DD606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GLWJCK4u
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eKnJYaaVEkJoQbFTI/rdZ8o66lY4K9/D54T/NnCWMda5jylDSptO94ugDTCYTRSjoAUSA1v3AhIcyq0gOXh5GmyKTnkriUlGrnkbvpaq6udxz+OD58sW4IOKrI7hOXH8BM08jZdEX5JhskgJPyQt+6yFBdIUdheHCnZbF/nBSauow7eQJUXjwb92BgF3hrlIe9va31/vgmVIz4NvYHhRCf6tb3kbCm1ENdqlxlTkGft1K6BRNTT1i8j+DkKjvUJC7FNSbAlqkMfvFRgLBQC++az7CXfqIjrlFVZj9h++Qw2WiW7xnV0rVIJ8Q+6kGCUj2LNpjaZgE2PHrI1I+o/W0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k1+GAxbhmeo8UGzXlRLUi9S6KLrENrqTI6R6XHEsFyw=;
 b=cu33WQQZbAWyfqpUZd/r6Cc4Bv//QRtLCLpOokxmEdrTqWU6ovBCUKYpVI9y9jPiEjwBDZypYmK+35QDpxAI32cuqwpP0hAya4xKYJDn3W4Nq5hgYDgAHBGpLdyEwJfDrzz3m+vaDZrwL+onOtxpQ7QU8E/4u4UEXnjYDulyXInHZT7mhYSSBYEDCAsLEqd8krwODaw7WEkeIIElscydcJspy6Pl2PJNgIXXOxPROJEiTMQPmKkM2r6AIX6OvPvCd+xVTi39Ye4fnLdYD14QEcGVqh6zJE50IPSnUdQD6RCkhdtvB/y9NMgqQ28VV85qFbXMt4sbDz4e4jjGSr/BGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k1+GAxbhmeo8UGzXlRLUi9S6KLrENrqTI6R6XHEsFyw=;
 b=GLWJCK4uoLX/PwrIhu/ma8m1FTTxt/HztBgveNoF+TgbiYHfTiHi8qutGVF1xBvlT5AehoLYo+5brXbnw+OceI8yQx7zg2VLTf0fUeV5MKj1fR1snBqMOYkEPFFRmhoahh+5+0bTpxTsSHar1NsGMR0naL6iZkUHMoE9H31HBFQ7WfbhPksQ9SC1At/g59oekG2IODXijP3w44svKHiF8QW7AY5HrfC4AQcdZqX2QgCvGPzxYIS3vIfzzHTiYJboiz0k2wJUGkcQKMSWOeoB2kp5MxpHnbNc67aPBsPbXnskEBqlN01Vw93uHsuDMi6hjoTqMaS32V+dewJild/8Sg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by MN2PR12MB4143.namprd12.prod.outlook.com (2603:10b6:208:1d0::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:05:17 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:05:17 +0000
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
Subject: [PATCH net-next v24 06/14] virtio_net: Query and set flow filter caps
Date: Wed,  2 Dec 2026 17:04:54 +0200
Message-ID: <20261202150502.3350030-7-shshitrit@nvidia.com>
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
X-MS-Office365-Filtering-Correlation-Id: b87f1314-a705-48fa-872f-08df5085acb1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	WPz1aZChMCNU119syLcAm9crI/Gkzdiz93rMHXItDYiWiK3ca/zlekFbjI8icC+Y/3n6ylaqvuhMflZSweayC1kP7ECtDtyO3pgqHAW4+BWRhvz3zvoacoRuKjO+/gFAusjob99Q25A4LczrYlIJf9ARBCgDALtfzX9P3ZR+/OJNJd56xeDBsboh88rS0BS1xsxwYiqlHitqL9Ym2cZ1KintwBht5bh9Gfk+7eYUK2TKQzXpRyBn+OjhNxTr9ngZwSbVYJ+k2909lo2RLh3VkmS3E20FBCtisY3QUNUMc9aCXXj13vqJlMk9XvmpxGMKEVuLZy+K7alfYeLbkUHISXMv0dE/B/sKNo9uqNmiGRMI+Pdmr6wAbu5tfwP3uHIc/REv8VrtyGtR3HhkVnB6HX2YqNrG87rNiQbh4QRADOulxwrw7QrqbOjZEeqWc+bHWYG7Td5c7Kmwkbd+x9fhjKGuiefwvDqEjX6HsSTvEYczMVZSxMXpPnC47ruMaNCJxw8TZiY2HOykc1xU0naEkC5H6Vd0r/q2W2gA435WdvhAAE63SpcDmcgwAGMfHLQ/7Wu5GMcIe+qge5kYaw86hGgYS2d64J49v0qmyQQKaA/6pCJqeCIUcztcclXKfev9x1XiA2XTCi/y+3UgZTIiLnAy78wxMnU8CudLVlfGXwc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HklVpboOKdCHuoEHUFdwUDbp87d56mllrJR+Db2wYHcj4uVlLgyEvSNO2CS+?=
 =?us-ascii?Q?pP+BBD+U42XmDWmfcI/ixFwpnIA+iU+oiGLpk5/uSCWVA0EWMVLW8TafI0GY?=
 =?us-ascii?Q?kb5QCMbVsln34F0OQMV+gQpjmjjMrh/II62B2mUmT2RjFjIyilJAs9MZoxN5?=
 =?us-ascii?Q?vEGfMjhKyNn+sEUaDE/ZqJ33f/yMiI0m3drlY5RSZyG1k0IgHDSzCG7wEvf6?=
 =?us-ascii?Q?3iGh4uUFtLA8hUR2hWH2Odo6RVCoo7aYbsnOi+dv9i0G2J6OOxoXJW60cjLJ?=
 =?us-ascii?Q?rkad1rAd1tewbNCQc56OX/+Tjr7IeCVBFi7MKJqlnR8gsdEBhLNidCuafz6J?=
 =?us-ascii?Q?tXwu0FabdYMQTb55L20WdfuJoe0V2B2DP1yT6buRGImofieltMt1PgArBkRp?=
 =?us-ascii?Q?znqf0s1fMllSqcPf3PggAkS2j8QKIU82xGmKxh+blqJFURWPEnpclcy2Mx6I?=
 =?us-ascii?Q?tn6Qcq9PbyDUeOQ7Vwf0zyVqpZwZ0uwvxR3jlNBzYp1hISMZ/fKvioVZa08S?=
 =?us-ascii?Q?fv/OqqsuMuUPmBSuQYz0zuHOwXaEMaHlWNtAU/DTnENmeOPGEYNtG29XHN7q?=
 =?us-ascii?Q?hy/4ZcgyOcI/HsBhZcknkwctDizpcBdoLN5HUkYKWVFXTfREk/Fo5iYPfu7n?=
 =?us-ascii?Q?PDhylKXZw9lsTpywG8R4YJMkNab11GQUGeSHWsr/yTqXtTqXuPaguC+GWiJk?=
 =?us-ascii?Q?IFt3ufySzjpluMujoHxLLj+LthFodUEStbhJkilTjfcJdOfXPIxhEz0lHK27?=
 =?us-ascii?Q?LHzUtTLU01YUe2sV0hJ0SXAgPB5pExY4HnNT88kcmZ/x9r3dj8K5t9HPDE2k?=
 =?us-ascii?Q?SqzAM9bOki2eVDAsELZUzRGKBXqNPYo3jBVuPOUG6JLL9YB6jN9hiG8HmBVU?=
 =?us-ascii?Q?P2nCExwrfBNotf20L5lsnXrYivuyH7caq6k7r/kjKkXxLGu2rJCL3YJA4G5A?=
 =?us-ascii?Q?V6rwy0tcTnSwlo1B5ZJ1Oimtm/7wCM2s/rws7v47LO7FmH56Ramr8pEPKrQB?=
 =?us-ascii?Q?7T7Xlv1mODLCYLkZ3onkB2tsDfNTSXqLjjOHReuI/+fSM80ZNigu8odud1rH?=
 =?us-ascii?Q?QUO6TBOmHt0FBnFbuetDGbHaxLzzEFCcvEnJGE1WHttG99AciyOXQsBpKHMg?=
 =?us-ascii?Q?jfizHvUO6DFCv1Pio1SnuikOgn/QKAsRFuHDyMN3jX8RUgG0JMvcsImDK9T3?=
 =?us-ascii?Q?J9i+mU+SS/3ZQAz4uQJe0cpgSiWqh0EkNksdYrxnZSirjURxTV006fjYl0im?=
 =?us-ascii?Q?zh5xyFmBeTm37u7ZYlgBuJIVtRlc9AViezwrTpk25Yh1b+FXEzEAZKcWey05?=
 =?us-ascii?Q?FmAZ6oj3IuA2OWt1dS/2hdmUzvVd94dy/iAyo2auaFrus1nQLB8tqnnU0oYi?=
 =?us-ascii?Q?Utspot2+v8lq+3AEyVRXsICq0AHh50xvtqtkNxD0ik7LKWK3Yk6O/hf9mvBw?=
 =?us-ascii?Q?FM1w+uuSq+c2xQl1PhPcn5p1ndC8upGLpIdx35Gpc1J3lbbzcl8B3SOmRT5c?=
 =?us-ascii?Q?G/rm5H/awmAEDPfXZE9c4m01xciu89sKNC5LoLk6zHg1Kq0DQu4igyQC7Ssz?=
 =?us-ascii?Q?h0jlbm1zPDYYZCEQ2felR8KzVg/NyQiknWMrN8SVYbDoDLLlIGW22Ezzviaj?=
 =?us-ascii?Q?W5NIO7S2SihPRnEJll3u4EaaN2vVVVl+lkaat8sxNi6yRUkwzXS6vJ5RU4Uw?=
 =?us-ascii?Q?5ht+NwXFrSPWpEW+oCC3cxTa2Ip+WVqQp0RtP4bTv2rjj6Yb1fSoDzLOTUX+?=
 =?us-ascii?Q?NGdUyvO7PQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b87f1314-a705-48fa-872f-08df5085acb1
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:05:16.9159
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LJQB8Nsy7vOKGGqZlKYic7menT2VnTfrY2UYeJ1CTV49hUHO8RO69Sxcvn/LEPU5etiyGw2BJ+iUZUc9vyxILA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4143

When probing a virtnet device, attempt to read the flow filter
capabilities. In order to use the feature the caps must also
be set. For now setting what was read is sufficient.

This patch adds uapi definitions virtio_net flow filters define in
version 1.4 of the VirtIO spec.

Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
Signed-off-by: Daniel Jurgens <danielj@nvidia.com>
Reviewed-by: Parav Pandit <parav@nvidia.com>
---
 drivers/net/virtio_net.c           | 237 +++++++++++++++++++++++++++++
 include/uapi/linux/virtio_net_ff.h |  91 +++++++++++
 2 files changed, 328 insertions(+)
 create mode 100644 include/uapi/linux/virtio_net_ff.h

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 5eef2c3159638..03aea14da492e 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -27,6 +27,10 @@
 #include <net/netdev_queues.h>
 #include <net/xdp_sock_drv.h>
 #include <net/page_pool/helpers.h>
+#include <linux/virtio_admin.h>
+#include <net/ipv6.h>
+#include <net/ip.h>
+#include <uapi/linux/virtio_net_ff.h>
 
 static int napi_weight = NAPI_POLL_WEIGHT;
 module_param(napi_weight, int, 0444);
@@ -284,6 +288,14 @@ static const struct virtnet_stat_desc virtnet_stats_tx_speed_desc_qstat[] = {
 	VIRTNET_STATS_DESC_TX_QSTAT(speed, ratelimit_packets, hw_drop_ratelimits),
 };
 
+struct virtnet_ff {
+	struct virtio_device *vdev;
+	bool ff_supported;
+	struct virtio_net_ff_cap_data *ff_caps;
+	struct virtio_net_ff_cap_mask_data *ff_mask;
+	struct virtio_net_ff_actions *ff_actions;
+};
+
 #define VIRTNET_Q_TYPE_RX 0
 #define VIRTNET_Q_TYPE_TX 1
 #define VIRTNET_Q_TYPE_CQ 2
@@ -475,6 +487,8 @@ struct virtnet_info {
 
 	struct virtio_net_rss_config_hdr *rss_hdr;
 
+	struct virtnet_ff ff;
+
 	/* Must be last as it ends in a flexible-array member. */
 	TRAILING_OVERLAP(struct virtio_net_rss_config_trailer, rss_trailer, hash_key_data,
 		u8 rss_hash_key_data[NETDEV_RSS_KEY_LEN];
@@ -518,6 +532,7 @@ static struct sk_buff *virtnet_skb_append_frag(struct receive_queue *rq,
 static void virtnet_xsk_completed(struct send_queue *sq, int num);
 static void free_unused_bufs(struct virtnet_info *vi);
 static void virtnet_del_vqs(struct virtnet_info *vi);
+static void remove_vq_common(struct virtnet_info *vi);
 
 enum virtnet_xmit_type {
 	VIRTNET_XMIT_TYPE_SKB,
@@ -5794,6 +5809,199 @@ static const struct netdev_stat_ops virtnet_stat_ops = {
 	.get_base_stats		= virtnet_get_base_stats,
 };
 
+static size_t get_mask_size(u16 type)
+{
+	switch (type) {
+	case VIRTIO_NET_FF_MASK_TYPE_ETH:
+		return sizeof(struct ethhdr);
+	case VIRTIO_NET_FF_MASK_TYPE_IPV4:
+		return sizeof(struct iphdr);
+	case VIRTIO_NET_FF_MASK_TYPE_IPV6:
+		return sizeof(struct ipv6hdr);
+	case VIRTIO_NET_FF_MASK_TYPE_TCP:
+		return sizeof(struct tcphdr);
+	case VIRTIO_NET_FF_MASK_TYPE_UDP:
+		return sizeof(struct udphdr);
+	}
+
+	return 0;
+}
+
+static int virtnet_ff_init(struct virtnet_ff *ff, struct virtio_device *vdev)
+{
+	size_t ff_mask_size = sizeof(struct virtio_net_ff_cap_mask_data) +
+			      sizeof(struct virtio_net_ff_selector) *
+			      VIRTIO_NET_FF_MASK_TYPE_MAX;
+	struct virtio_admin_cmd_query_cap_id_result *cap_id_list;
+	struct virtio_net_ff_selector *sel;
+	unsigned long sel_types = 0;
+	size_t real_ff_mask_size;
+	int err;
+	int i;
+
+	if (!vdev->config->admin_cmd_exec)
+		return -EOPNOTSUPP;
+
+	cap_id_list = kzalloc(sizeof(*cap_id_list), GFP_KERNEL);
+	if (!cap_id_list)
+		return -ENOMEM;
+
+	err = virtio_admin_cap_id_list_query(vdev, cap_id_list);
+	if (err)
+		goto err_cap_list;
+
+	if (!(virtio_cap_in_list(cap_id_list, VIRTIO_NET_FF_RESOURCE_CAP) &&
+	      virtio_cap_in_list(cap_id_list, VIRTIO_NET_FF_SELECTOR_CAP) &&
+	      virtio_cap_in_list(cap_id_list, VIRTIO_NET_FF_ACTION_CAP))) {
+		err = -EOPNOTSUPP;
+		goto err_cap_list;
+	}
+
+	ff->ff_caps = kzalloc(sizeof(*ff->ff_caps), GFP_KERNEL);
+	if (!ff->ff_caps) {
+		err = -ENOMEM;
+		goto err_cap_list;
+	}
+
+	err = virtio_admin_cap_get(vdev,
+				   VIRTIO_NET_FF_RESOURCE_CAP,
+				   ff->ff_caps,
+				   sizeof(*ff->ff_caps));
+
+	if (err)
+		goto err_ff;
+
+	if (!le32_to_cpu(ff->ff_caps->groups_limit) ||
+	    !le32_to_cpu(ff->ff_caps->classifiers_limit) ||
+	    !le32_to_cpu(ff->ff_caps->rules_limit) ||
+	    !le32_to_cpu(ff->ff_caps->rules_per_group_limit) ||
+	    !ff->ff_caps->selectors_per_classifier_limit) {
+		err = -EINVAL;
+		goto err_ff;
+	}
+
+	/* VIRTIO_NET_FF_MASK_TYPE start at 1 */
+	for (i = 1; i <= VIRTIO_NET_FF_MASK_TYPE_MAX; i++)
+		ff_mask_size += get_mask_size(i);
+
+	ff->ff_mask = kzalloc(ff_mask_size, GFP_KERNEL);
+	if (!ff->ff_mask) {
+		err = -ENOMEM;
+		goto err_ff;
+	}
+
+	err = virtio_admin_cap_get(vdev,
+				   VIRTIO_NET_FF_SELECTOR_CAP,
+				   ff->ff_mask,
+				   ff_mask_size);
+
+	if (err)
+		goto err_ff_mask;
+
+	ff->ff_mask->count = min_t(u8, ff->ff_mask->count,
+				   VIRTIO_NET_FF_MASK_TYPE_MAX);
+
+	ff->ff_actions = kzalloc(sizeof(*ff->ff_actions) +
+					VIRTIO_NET_FF_ACTION_MAX,
+					GFP_KERNEL);
+	if (!ff->ff_actions) {
+		err = -ENOMEM;
+		goto err_ff_mask;
+	}
+
+	err = virtio_admin_cap_get(vdev,
+				   VIRTIO_NET_FF_ACTION_CAP,
+				   ff->ff_actions,
+				   sizeof(*ff->ff_actions) + VIRTIO_NET_FF_ACTION_MAX);
+
+	if (err)
+		goto err_ff_action;
+
+	ff->ff_actions->count = min_t(u8, ff->ff_actions->count,
+				      VIRTIO_NET_FF_ACTION_MAX);
+	if (!ff->ff_actions->count) {
+		err = -EINVAL;
+		goto err_ff_action;
+	}
+
+	err = virtio_admin_cap_set(vdev,
+				   VIRTIO_NET_FF_RESOURCE_CAP,
+				   ff->ff_caps,
+				   sizeof(*ff->ff_caps));
+	if (err)
+		goto err_ff_action;
+
+	real_ff_mask_size = sizeof(struct virtio_net_ff_cap_mask_data);
+	sel = (void *)&ff->ff_mask->selectors;
+
+	for (i = 0; i < ff->ff_mask->count; i++) {
+		/* If the selector type is unknown it may indicate the spec
+		 * has been revised to include new types of selectors
+		 */
+		if (!sel->type || sel->type > VIRTIO_NET_FF_MASK_TYPE_MAX)
+			break;
+
+		if (sel->length != get_mask_size(sel->type) ||
+		    test_and_set_bit(sel->type, &sel_types)) {
+			err = -EPROTO;
+			goto err_ff_action;
+		}
+		real_ff_mask_size += sizeof(*sel) + sel->length;
+		if (real_ff_mask_size > ff_mask_size) {
+			err = -EPROTO;
+			goto err_ff_action;
+		}
+		sel = (void *)sel + sizeof(*sel) + sel->length;
+	}
+	ff->ff_mask->count = i;
+
+	err = virtio_admin_cap_set(vdev,
+				   VIRTIO_NET_FF_SELECTOR_CAP,
+				   ff->ff_mask,
+				   real_ff_mask_size);
+	if (err)
+		goto err_ff_action;
+
+	err = virtio_admin_cap_set(vdev,
+				   VIRTIO_NET_FF_ACTION_CAP,
+				   ff->ff_actions,
+				   sizeof(*ff->ff_actions) + ff->ff_actions->count);
+	if (err)
+		goto err_ff_action;
+
+	ff->vdev = vdev;
+	ff->ff_supported = true;
+
+	kfree(cap_id_list);
+
+	return 0;
+
+err_ff_action:
+	kfree(ff->ff_actions);
+	ff->ff_actions = NULL;
+err_ff_mask:
+	kfree(ff->ff_mask);
+	ff->ff_mask = NULL;
+err_ff:
+	kfree(ff->ff_caps);
+	ff->ff_caps = NULL;
+err_cap_list:
+	kfree(cap_id_list);
+
+	return err;
+}
+
+static void virtnet_ff_cleanup(struct virtnet_ff *ff)
+{
+	if (!ff->ff_supported)
+		return;
+
+	kfree(ff->ff_actions);
+	kfree(ff->ff_mask);
+	kfree(ff->ff_caps);
+	ff->ff_supported = false;
+}
+
 static void virtnet_freeze_down(struct virtio_device *vdev)
 {
 	struct virtnet_info *vi = vdev->priv;
@@ -5811,6 +6019,10 @@ static void virtnet_freeze_down(struct virtio_device *vdev)
 	netif_tx_lock_bh(vi->dev);
 	netif_device_detach(vi->dev);
 	netif_tx_unlock_bh(vi->dev);
+
+	rtnl_lock();
+	virtnet_ff_cleanup(&vi->ff);
+	rtnl_unlock();
 }
 
 static int init_vqs(struct virtnet_info *vi);
@@ -5838,6 +6050,20 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 			goto err_destroy_pools;
 	}
 
+	/*
+	 * Initialize flow filters. Not supported is an acceptable and common
+	 * return code
+	 */
+	rtnl_lock();
+	err = virtnet_ff_init(&vi->ff, vi->vdev);
+	if (err && err != -EOPNOTSUPP) {
+		rtnl_unlock();
+		virtnet_freeze_down(vi->vdev);
+		remove_vq_common(vi);
+		return err;
+	}
+	rtnl_unlock();
+
 	netif_tx_lock_bh(vi->dev);
 	netif_device_attach(vi->dev);
 	netif_tx_unlock_bh(vi->dev);
@@ -7142,6 +7368,15 @@ static int virtnet_probe(struct virtio_device *vdev)
 
 	virtio_device_ready(vdev);
 
+	/* Initialize flow filters. Not supported is an acceptable and common
+	 * return code
+	 */
+	err = virtnet_ff_init(&vi->ff, vi->vdev);
+	if (err && err != -EOPNOTSUPP) {
+		rtnl_unlock();
+		goto free_unregister_netdev;
+	}
+
 	if (vi->has_rss || vi->has_rss_hash_report) {
 		if (!virtnet_commit_rss_command(vi)) {
 			dev_warn(&vdev->dev, "RSS disabled because committing failed.\n");
@@ -7226,6 +7461,7 @@ static int virtnet_probe(struct virtio_device *vdev)
 
 free_unregister_netdev:
 	unregister_netdev(dev);
+	virtnet_ff_cleanup(&vi->ff);
 free_failover:
 	net_failover_destroy(vi->failover);
 free_page_pools:
@@ -7275,6 +7511,7 @@ static void virtnet_remove(struct virtio_device *vdev)
 	virtnet_free_irq_moder(vi);
 
 	unregister_netdev(vi->dev);
+	virtnet_ff_cleanup(&vi->ff);
 
 	net_failover_destroy(vi->failover);
 
diff --git a/include/uapi/linux/virtio_net_ff.h b/include/uapi/linux/virtio_net_ff.h
new file mode 100644
index 0000000000000..f9e771a0baff1
--- /dev/null
+++ b/include/uapi/linux/virtio_net_ff.h
@@ -0,0 +1,91 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note
+ *
+ * Header file for virtio_net flow filters
+ */
+#ifndef _LINUX_VIRTIO_NET_FF_H
+#define _LINUX_VIRTIO_NET_FF_H
+
+#include <linux/types.h>
+#include <linux/stddef.h>
+
+#define VIRTIO_NET_FF_RESOURCE_CAP 0x800
+#define VIRTIO_NET_FF_SELECTOR_CAP 0x801
+#define VIRTIO_NET_FF_ACTION_CAP 0x802
+
+/**
+ * struct virtio_net_ff_cap_data - Flow filter resource capability limits
+ * @groups_limit: maximum number of flow filter groups supported by the device
+ * @classifiers_limit: maximum number of classifiers supported by the device
+ * @rules_limit: maximum number of rules supported device-wide across all groups
+ * @rules_per_group_limit: maximum number of rules allowed in a single group
+ * @last_rule_priority: priority value associated with the lowest-priority rule
+ * @selectors_per_classifier_limit: maximum selectors allowed in one classifier
+ */
+struct virtio_net_ff_cap_data {
+	__le32 groups_limit;
+	__le32 classifiers_limit;
+	__le32 rules_limit;
+	__le32 rules_per_group_limit;
+	__u8 last_rule_priority;
+	__u8 selectors_per_classifier_limit;
+	/* private: */
+	__u8 reserved[2];
+};
+
+/**
+ * struct virtio_net_ff_selector - Selector mask descriptor
+ * @type: selector type, one of VIRTIO_NET_FF_MASK_TYPE_* constants
+ * @flags: selector flags, see VIRTIO_NET_FF_MASK_F_* constants
+ * @reserved: must be set to 0 by the driver and ignored by the device
+ * @length: size in bytes of @mask
+ * @reserved1: must be set to 0 by the driver and ignored by the device
+ * @mask: variable-length mask payload for @type, length given by @length
+ *
+ * A selector describes a header mask that a classifier can apply. The format
+ * of @mask depends on @type.
+ */
+struct virtio_net_ff_selector {
+	__u8 type;
+	__u8 flags;
+	__u8 reserved[2];
+	__u8 length;
+	__u8 reserved1[3];
+	__u8 mask[] __counted_by(length);
+};
+
+#define VIRTIO_NET_FF_MASK_TYPE_ETH  1
+#define VIRTIO_NET_FF_MASK_TYPE_IPV4 2
+#define VIRTIO_NET_FF_MASK_TYPE_IPV6 3
+#define VIRTIO_NET_FF_MASK_TYPE_TCP  4
+#define VIRTIO_NET_FF_MASK_TYPE_UDP  5
+#define VIRTIO_NET_FF_MASK_TYPE_MAX  VIRTIO_NET_FF_MASK_TYPE_UDP
+
+/**
+ * struct virtio_net_ff_cap_mask_data - Supported selector mask formats
+ * @count: number of entries in @selectors
+ * @reserved: must be set to 0 by the driver and ignored by the device
+ * @selectors: packed array of struct virtio_net_ff_selector.
+ */
+struct virtio_net_ff_cap_mask_data {
+	__u8 count;
+	__u8 reserved[7];
+	__u8 selectors[];
+};
+
+#define VIRTIO_NET_FF_MASK_F_PARTIAL_MASK (1 << 0)
+
+#define VIRTIO_NET_FF_ACTION_DROP 1
+#define VIRTIO_NET_FF_ACTION_RX_VQ 2
+#define VIRTIO_NET_FF_ACTION_MAX  VIRTIO_NET_FF_ACTION_RX_VQ
+/**
+ * struct virtio_net_ff_actions - Supported flow actions
+ * @count: number of supported actions in @actions
+ * @reserved: must be set to 0 by the driver and ignored by the device
+ * @actions: array of action identifiers (VIRTIO_NET_FF_ACTION_*)
+ */
+struct virtio_net_ff_actions {
+	__u8 count;
+	__u8 reserved[7];
+	__u8 actions[] __counted_by(count);
+};
+#endif
-- 
2.49.0

