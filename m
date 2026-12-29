Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561109;
	b=NF4nbdVOlupgQhj2oUVgF4mSobSLvXBXwb0RSPn9ci9EXCdO3iQ/uXgereQCTqIiCvwJ
	 p8EIIVoB4yGjwBnRouworzGob+UfOxpnO7xQAqNY6y9Fm2aiJcsp4gK6i6zN/rbP1uUQc
	 1FB5bAtOqhP3aIIeQAIT9INAi7rs6IVQCb6RUpo2XZ7B3EUlq6gGnixzolruaxy4iw2bs
	 +Lr1jgpCmUa2+HJQARPPltbFG1FewDAApOlhj0jaz8WbvVuplqwQ4jBLluN0zGSguT3bg
	 nr5oIefYisBNtqhYfgZPf3A35gp89pG5xObNwDY28XJ5VM5D88HxCeDumrc9CnxrHJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561109;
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
	bh=EICY1WANNYvufI8acsdIMe+6lwvnQcNOKNpL7k5xjsA=;
	b=ZejWDYSmBpCtZegozvMIoqn3V8Rrlka7TwLe5QTqpPJsJuavGvdmiZx5BC0wEJgXGPPy
	 bnW7NiiGN/lOjOx75srhKiM9HnZoOV0p/eHVUXWHlRvmmvSAlasMfnRKZYt/fpfLj7jk9
	 T0vV6CakykCu/RLXkT4IHLJmu9O0Jv55wSZ6wH06waQy8ZZ4Bs06jfN0zQtWGEidNZh+y
	 g6hcMJWTBJjJpbHgEvTLowx5Mvjs1+smGkfWhnkpZHXxLAGkZIuLNlmAT8Zd5oMAYr7Cq
	 yxd0sovvvLbk14M7xA+g+0005iByl5GZ0tg/0stdxhpfZ7UtOpfUxidXP4NFTiorzxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JslFm5sG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.65
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012065.outbound.protection.outlook.com [40.107.209.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C920606A69A
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 16:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C920606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JslFm5sG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l5pe0pgEh6BJ36/Gh0RrwDvgys6YBQyNgGT7I3sFH1FcHHwUs/fjLmlNwdjvaVKWzbbWzvrppkAYzcvJoQkcZBsH9Y/ljI1mZMmkZiGn76mZNypTVuX4jlXwHhQHBc7tyA+6ZuusL98bTI2ajPpLB/pb3XAfW+CEiRhATvPtl9M81eBjgi06MBuxANnueGnJXHCJjQ9JxA83jmH/2LRDLDMgjvRjF/IfSZ9FXBO8oh/iOzh+LViXWY+u032SDMKEo7YmgVFgBYEyLZwRJYoc40/46SQ3uNNBShcAJU+WQ4rAoWVW9FiMQrw+SFDZP6Vlt7mgtMiOFCvP8eL+vmod3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EICY1WANNYvufI8acsdIMe+6lwvnQcNOKNpL7k5xjsA=;
 b=ed0SDZCxAJoR1fX2D/uczE3gfqStvuTG9jPkBLbFsCBb2xVMT5Dr+jI3NAPznNdcEc0Y4fS147q/I1XORdC51qVFInC3J7NRKPrl9s2XTsCWhQoFA8Bekyfe6kTsPemGbMRFqzOJ1VDobagYTnDNEjCpwLijhCphxVlQ3alUkAPtjIi9yzSesPlsUZCeD4nIjw/lY8iIzhVKS/Qnyc3QvRbCGltW9+FbdMAJHeQQDgCLLVGuA+3t7SIafrpboiZP2u6ck8OIvxhN/5gpInbmjN1NLPW7W/UMC4fUHFkjULnJAqscFmvx8SxMiDuPAb6mUMDznRtVN/lCRgWh45x59g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EICY1WANNYvufI8acsdIMe+6lwvnQcNOKNpL7k5xjsA=;
 b=JslFm5sGfVNLjDEF3+MZU8vPqL6lotXf34NyRdZci3cAQM9srzanFG99k2Y2VhcJa7N18QvVb+v6pn/zuV21wU4UvYsFwSh0+oXT0C8qY+d9GHdNsQQfCrZWqVJ10sYJXeoMh4La4bjDCkBD7A45pzmFoOH+mFrRtU4PZ3lv7SHUdF8YY4bHbHv/bS8CRz8ae1J04dHlUWeveobIisOV8RR789s2m8nmJGg/c0yJAAq0WE1Z8m1x9eQAbmrZ6jJia+Olmu2Lbxy+sass2Dao7ajGJAw9dQwcB5A7CpxOT8FQOcCZu4oDKD2hNMOAnubXA8n8a55KULAMbg6ggCm+Gw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by BL1PR12MB5754.namprd12.prod.outlook.com (2603:10b6:208:391::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 16:18:23 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 16:18:23 +0000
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
	danielj@nvidia.com,
	gal@nvidia.com,
	tariqt@nvidia.com
Subject: [PATCH v2 1/3] virtio_pci: Use GFP_ATOMIC under admin virtqueue spinlock
Date: Tue, 29 Dec 2026 18:19:03 +0200
Message-ID: <20261229161905.37776-2-shshitrit@nvidia.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261229161905.37776-1-shshitrit@nvidia.com>
References: <20261229161905.37776-1-shshitrit@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TLZP290CA0006.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::16) To BL0PR12MB5505.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL0PR12MB5505:EE_|BL1PR12MB5754:EE_
X-MS-Office365-Filtering-Correlation-Id: e0a865b3-61e3-4b6b-4369-08df65c75c71
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|376014|261223233116899003|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261021123027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ygNqh2V1Dk21TxfXzCUWGjBfet8er+RfmZe6Fm6aH/QKRlQajvpH7Ez6PAqIxhABgFQ5e+snotrkVNmfKjeJhmKuE12UgwTqJA7SFNMq7n678EUGClLG/KMmMIJGaOCR/I/rGXPcdAZdEkpqPL54R/t3PAvgM1tj9bNKvSA9SpmszDrOyuQM0ZrbJ27JwKmM7juFZP2dGALzaW/fJLrPNF7HLVb8p0tsd2l9aVQPeFfoULQ18M6BRMLUBtDtUV2M1GiKShbEyKXpMqab/+pTrF+NFTPWWL74mqBnHwTnQmx0U8xs62cEmadPTU12Gy796DpNsC7P0Dx4qfQSiemNASRYdOCe0c8Dn8f5o/djkUdh4x6aRFuLcYbZOPeASCKDMArdfWP3jJI4aT4VNqWp6F71Jvwj8PUtRUTJ+lubcD+iukwtFtiY2Q+0JLw4Q86MnGXV9TXogtI2uINx88ZlcKmvN0lXNv+cK7PhB9vn7/TjNpA9ezru8wQcK76tpMW3hs6eyxIrsoF4IspisLAhKGMjpRu/pAvupT4/+RCeq7SFj07p4Tgp7kZOF59O8U/Cclnf5196hmiTWqs3JOlnHx+CVrc+N25zERrdMWI5egUAbcYxU2ODXLtwBgxlMGy1cvt/1mDEsB438G9rj4R6nSCvKc6wSPCvLybx62qBu+s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(376014)(261223233116899003)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261021123027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1lXJ8w85hOYfSjHh4xgmxdSaDUOqJMbFP0GLWB//SnmHfaQsgBr6RdhHd0wf?=
 =?us-ascii?Q?hyytu9nUMU7hJI3wSicpTTX/UxSlxzAavx/a8EQkgr/O4HQ+BorxjLMC5qTB?=
 =?us-ascii?Q?uY9cY7NeJPLE7bc+QaKQV1MqucRYDFRrv5PpQMM3Lfb9OMGmyn9ZWl0OsQv4?=
 =?us-ascii?Q?qaPhaMqE0/z0tUvkIPwJCs7b+B7IPn4xRXZ/yOBlT6g8mnHl/IovjTwJzIjt?=
 =?us-ascii?Q?+xkLObiJNEj+JyiQ/wa8KWlsDSqEMmxaFhU2ruq0W6Oi/mo6p2tN+eVIRyVZ?=
 =?us-ascii?Q?1tB6DHXqV38B3vy3XTXxbzAIZEVb3Chnn61ZE4fgpYFI7fLELeqpXm83loEw?=
 =?us-ascii?Q?76XRGDgT6Ywhj0NqisO4U7zzS/DSqCANHaFnjwelW9wMKXYIz832cn/71Ifd?=
 =?us-ascii?Q?dzPtSRmRvYvW4MCe9hG1rwZ0ay1hea6BWNoZwoq3rH1dnKKgJw2uU5pIr2/w?=
 =?us-ascii?Q?lKaqpMcu1gfD0uOrmje6wfejw2NCY57+xKrLNIVqvXnlRwaqFRNRUBZTfnVf?=
 =?us-ascii?Q?chadx4wjBbHsJIj6fbtxToYIxJEunxWRCEIWs2jn8saAWfcrt0hDqZmZEtdB?=
 =?us-ascii?Q?b+XNunpfHmNKD0U3RSPIPv2nxQ88HeH39p/vG63/yQKLVgzhOek4q+P5XIV2?=
 =?us-ascii?Q?/Mz29Z/333IsQvD/7G7O0pLKzx2nJUTX23wIhBRF9wFHgk4stK3nQFtSzlcY?=
 =?us-ascii?Q?tRTE81VZzNyzsg9duddZ5Jq9kKIMEEqY1MzJn/FokMT1D30MpRhfjwk0Gqn1?=
 =?us-ascii?Q?6PyJcB86hqUsxYigrO1n+thP0FEk3maw1b8V+wXqAevCmcSiGkViVor+uNIz?=
 =?us-ascii?Q?tMerDVGfPR01hpsmvPue7sy2evGp/vUsjzzf47NoX/nojNBAzkFVtVbwMBUj?=
 =?us-ascii?Q?BQ7FBy2LSJjeABdggGDvKBOacwXStVRy4xaB0JnSXvABdndjopxK930n8jD3?=
 =?us-ascii?Q?dKyPx5EQbIh8zC7U77/zkyG8a8AFtLBTTmbKYUyj9eILApItQgnCZNvA9Iqj?=
 =?us-ascii?Q?9j5o+r0VG0CWIiulqOgpj5CeylCfNSmLqyTjMfQbg6SJ1VoIEYgUhLrmkNbd?=
 =?us-ascii?Q?K/xaunc27q2uM73NLLspCuevU4t9EXqRnCQbgM6hvikmsZfM1+jh4BmPDXbN?=
 =?us-ascii?Q?124F2neOqDvaUDNYu+K6v3+uBcib5N6x5Kp6QDRgSvy99y4iC19o9X41eVZN?=
 =?us-ascii?Q?VvhZKZqPUm5X0bcFoxR3jBc1G4jqRuv/ACU4/NW7AaWBh1DOXBrFYM+whOO3?=
 =?us-ascii?Q?nh9ZSizYUUQlmmVhVkqs4rHZZcKEv+Kupv4/vVcpvjvVxEaeqTQuvrmqjPxE?=
 =?us-ascii?Q?tXLjFXC3TxQ9OiqQcAZN2fOUY4iGWuOV3eoH+WwQxBhJUC0faXy6hBlG0ck4?=
 =?us-ascii?Q?EDz9aDE+a3fW1RSGsaK36vndC6ByCYpIbNIWtAvIdR7DXS+s5yTMBaCRo3Yl?=
 =?us-ascii?Q?3WgwhrupxER3wvW4+/VO+RC1pbrshyrUCCEXgbMqNWsnI1EWJt2shogpp3VT?=
 =?us-ascii?Q?00nLKI+Gn3EXbZkndMOZjk45cI5UX2XH+aU8NJ03QhGF08ZZFMSfVUCc6fFF?=
 =?us-ascii?Q?voYCqTdRX2lJvav0nG1XhFP0Eb5uhSlIXZ5nS6AJ15hyEGkBSDF4gZ80PGlz?=
 =?us-ascii?Q?bkF4iV5HXbGVJ7ntsumZ2eORREqsauYJHMdS3ai2eLKNlFy8oeeP90Px2XAj?=
 =?us-ascii?Q?0f2UfTWJyBGrGxofdJynYYG6OoqsZsKy1EV5eZnjDaAMqcDmYadXdkcA4srQ?=
 =?us-ascii?Q?bqZJE6d36A=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e0a865b3-61e3-4b6b-4369-08df65c75c71
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 16:18:23.6362
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DjPMygXZlbYV1VmMgIW+Sb8e98unIxb8aSRJIJn1Baep4i9rxrk1MsJ6syez6Vv1L30Z68ydvLNfxl5AS//gqQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5754

virtqueue_exec_admin_cmd() uses GFP_KERNEL while holding a spinlock
with interrupts disabled. GFP_KERNEL allocation is illegal while holding
a spinlock with interrupts disabled.
Hence, replace GFP_KERNEL with GFP_ATOMIC.

Fixes: 4c3b54af907e ("virtio_pci_modern: use completion instead of busy loop to wait on admin cmd result")
Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
Reviewed-by: Parav Pandit <parav@nvidia.com>
---
 drivers/virtio/virtio_pci_modern.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_pci_modern.c
index 28ccb2130e27..78b9972fbb16 100644
--- a/drivers/virtio/virtio_pci_modern.c
+++ b/drivers/virtio/virtio_pci_modern.c
@@ -101,7 +101,7 @@ static int virtqueue_exec_admin_cmd(struct virtio_pci_admin_vq *admin_vq,
 		return -EIO;
 
 	spin_lock_irqsave(&admin_vq->lock, flags);
-	ret = virtqueue_add_sgs(vq, sgs, out_num, in_num, cmd, GFP_KERNEL);
+	ret = virtqueue_add_sgs(vq, sgs, out_num, in_num, cmd, GFP_ATOMIC);
 	if (ret < 0) {
 		if (ret == -ENOSPC) {
 			spin_unlock_irqrestore(&admin_vq->lock, flags);
-- 
2.49.0

