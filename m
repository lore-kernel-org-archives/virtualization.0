Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223933;
	b=sfcuxGTr9X1SJgyjZ1qDLaoULPRYZ35QQL9lD+81eoKJJCk8FKmMCwjvDIcZiD73cpYg
	 agxMzhVwod6wfKlU8clX1xku4xiIKG5orVe7Fn4xeX+AoiITdZoXHu2FBvBhwUO/LRGqo
	 peawYXltmhTuvxOZOZyLwS3yd3q3haal2VPpb262i2lJhG4W7FT4kTUrIjv1uMwwUDoys
	 qT0nAmZJzlJ3Ls9+6ns7YKJVi/PvwlmtgQn0a5EZ+FtKV6TElO0QsUd38QTy+CKg2A+2G
	 nvYld11P/tRKd6dycYJUGFIcr5cepmuYiL28a81Pm0eknK/gITXukV05PTKcnwAWHTw==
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
	bh=Igm569/kNUgwY3A6s2LEo7qFV+mAWvXwAYPVfJrsSPU=;
	b=LIDzWcJahLkXP2/qXUJgWLNwL3pFkIdj4SZPw7FJjeX+DBmn6K+JlIocdpxPsS/PHSXw
	 PTdkJDw8FxROHtT61K2woBo83jlBMVvtGeGDHZSpxVGeiF6MZoRiF8+wBCyldXF6pu3zr
	 XTtgKbAZntoIbcLH8yCHLxk+FN4I9ehMniNkJyQlR/Ew9ozfjhyTeedAa0fh20Li31lhp
	 iLRBB9MyjlcXonXn3fJxd62elRkxcqAPlPKXdadUaSU/WEpvY6zL48RG7a8bwRp1sTaWG
	 N9a0zoWL40iQZqDMy5YY8Uxtnsxvya/B5IWCF96TFuQ1LZR+bDwen2AUsU3RQ9Ggsnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=i0cPUWYy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.44
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012044.outbound.protection.outlook.com [40.107.209.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D72606A68A
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 15:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81D72606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=i0cPUWYy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aL5ElgS7jwdSYrgIZkt1pJHZNQvKoaWiLjiy9mHGAd6AUfDQ8uz//jlOPC067+Bd2tZM51rr9E642QSLWz34O4+2PwivnoIjgGj80cSQOrYRMTcVqouAYMzSqyAJOw9H3nZECk4XDCSVJu8VQ5BfF4uXawHlB2buBmKMNKQiXyDIH4X++h6gWHfWZONV1HGNNOhVsUrebFsigKuBMlSiSQ7VY99pvxDsZzRwPB78QwdF98B6Y3uh+ZdaGOzmCAQ4onFMOjOJ+jW0fX5Q4U48efthrDUBGiUTeJ/vWVD1/cYuQj+GbOK7jUiqCQrO/Eq+Ow/brWOTj2G+2TEMLM0rAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Igm569/kNUgwY3A6s2LEo7qFV+mAWvXwAYPVfJrsSPU=;
 b=YVvUiW18UGtMyObVxLKSfSMUK40lO1toEdY5teTkkojzghvNa13ulIqzK6wz6grSDuejV9c+Knjfq27pdC7fzj4P82uzW79JKwzkYlmGyzELsaFE+BZjZZexjpwGqQElx+MNN4iqXJGyhMRYqxENQwMG5EJbBdDiqj4SmnY12FkaeFQCsYgTfsu5RL+MkS6UUc9wcOVSuYY6cYdGAC8bfAokpO04FeXqnJonCrnoQ4Cc4WRWCMPl32h2EEoKZl2l8bFT8LbvhZf8LTLSwuTX9Bi0A4TtwZdIPQYM6w1xXrGlZ8iVWAnottAe/wv/SgpP9jx2IvrfQHSe5+tEqYHHAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Igm569/kNUgwY3A6s2LEo7qFV+mAWvXwAYPVfJrsSPU=;
 b=i0cPUWYy7rNhM8bGoyo453tTsGfZ+bg83/KoG5gBmhy8tTUZR/BzWr8sdyZzhJlWGzkC5/Mu79wiXdNAY0eP3ELLJ8A9h7oSZEraM4bwkwAp8h/iCBZzvGblTktrdygHLq0On0F6wU+aq571cZcDm+LPWCmh/BlTzf7/xuu01AfgsPQ/ShplMNMNeRrGaBO1tbNpPFrNrPZDG+5DuV97C0NILdfEMIdVeH+gPbs6eBjYCECKs5ijYzU3rG41gIHvrPZa5a6qsMNURbr1gDrekGxKbB3J5IqDXJu4oTTSjV9AUAyd5f3QWGPgzBba2EHqlxoKrEV6E6pfnSO8NhYrMw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by MN2PR12MB4143.namprd12.prod.outlook.com (2603:10b6:208:1d0::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:05:27 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:05:27 +0000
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
Subject: [PATCH net-next v24 10/14] virtio_net: Use existing classifier if possible
Date: Wed,  2 Dec 2026 17:04:58 +0200
Message-ID: <20261202150502.3350030-11-shshitrit@nvidia.com>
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
X-MS-Office365-Filtering-Correlation-Id: cc619a1f-32c6-49d3-1ff8-08df5085b2e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	jr7A/6n9DGI4VnaZk2rDCIOo0TVPukX8+UyOQBBDVMS3KgCMya2uiBSVYraAR0+8eqi9tOlMJ3Z3q1flMTFbHJExLxEjWulv9XDgxZXup4lDmZSkzAXOJtukJl2+0bhRFYWWkYbkEm4otcUEPPnpBUL9hLAsICwOPWDcyEVkKgLFv/q4nAPKdMVPz4pwQBbaAiIfLkLtZQ5p1oK5zigJHteFq/qbhacq53pS6xBOedvf/DFjdDnxt2x6rKNKG8qz4JZMUEj/vhdHIZDVWtizVGDaF02e/AFKR0iEdBFfZ31YtYbLYwVJMEafUs33iorHjreegqZhpGPRbBi5/+eHZaawTGg+GvWsGHXwN683T2BmRSAHsZGYDInhOGT7NNkB3IM5VfckmMxkbpTHWx1KpunyWe4dcqCJhyvEuplYfyyan3/4luepzUnGB5k5soYTBFtiP4MvzQ1RMJaEV2IygY8JGpdC4giCrdjE3M81dl5gRWJ4JzEtZtwnLiDbGxiytZKqWrygRzPLEBq0P2hD3kfz10XAw0ynVBtzeqDM7ln4piRUUnlB9jl4YoOzcl69xrexEOstUseCjXEKXRj0/zxLRjNaRkTVoVb7JYYKxjulYlwgmAd0RwJPsmJRmVTw+Jk4l6VG6RnMzKz5wEcvufsgjF6lfwzag/EWXW384pE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3XSGiVl/bN1treW2Pt7BxXeTUTXR6dFHT3WlGVyIJxxX1W5EIJj80S1FEinz?=
 =?us-ascii?Q?4YSAKwSTFuhK7cfbw/xu79SgeldoVAVhJL5hXmlMLLcgUmqjPR94bWAeq1m9?=
 =?us-ascii?Q?QWCPXp8PEZ3MuZF+PPwQWW02ux4OEyNk+VEosmZu9NUqhRezGptILULcttgq?=
 =?us-ascii?Q?TTM5y7x2m//BqWA0kyAiwcEiRuT4SViKz6/PrMJL7zRtOvXXKZlB1J8ulkd9?=
 =?us-ascii?Q?dfHV8Y4iLGrYNpOg11u1rhS2SVP6Db1umnZR6poSCzJQKGewmv15xxHR7fXe?=
 =?us-ascii?Q?sxSSIOFaZmM5fMnwsAOlT4CH2+JLuFALRIBdjdscB7eUhTANPsPBj0GzGbZF?=
 =?us-ascii?Q?o14wowCpyR32Y2dX8W2vf3UkHBl2QR5w0BfG3cieQ4JDouLN9se7anZpDKMs?=
 =?us-ascii?Q?OMcKkULenBoDJfbOJ+vqwWYtACDwUx+KXbNb+1xnbzlOjjbQbb2rQp22pNpn?=
 =?us-ascii?Q?qC32LIjPwQ5gobgfo6OzmgZv3yqVqv8B7nL6Lm8zzfTCrEmftYAjUaEDTlTQ?=
 =?us-ascii?Q?3ITi8UuF5Sd8gmw6ANR3ERzlOMzBhsikbJnbbtyvFpFFEgTA/toeU+mifg7n?=
 =?us-ascii?Q?TIaKUfCySKx/SM4v45RlDJd/uKUHb1olb4hQzgRNkJEt3Os/HGvx+/Cljpcd?=
 =?us-ascii?Q?xLpG1rP6KYnWmWdzyVri+UlbG5oHy0LSBtnIoyDb9veCo8EguBcmg5liJOvk?=
 =?us-ascii?Q?DlB00cFIX618V5PvBTNZMcPIW19UCewuTi9rT8EqR9J38G5NW4LJZ2uv+80Y?=
 =?us-ascii?Q?PvpLbjJp65Shux1J5hHtbEjz6gQZNXtFip1eEDKHRcvZ164CDMaR4aMtxhf2?=
 =?us-ascii?Q?piAPRxKp9gy6AzQPE/SZ182mDfB5o0QBRikdHFO98LzmkRycsvR6n85UKR6Z?=
 =?us-ascii?Q?LYVljUJqVcBS/wG6KKfukzEUEvbzj8CZ0qseWKgV+ymYENqtn29L9nzNYdld?=
 =?us-ascii?Q?JCqMJfympu2rny0fMk0iMOehiKuepfK1DbmslsMktYd40eoxslOyb7xyUE3/?=
 =?us-ascii?Q?msRV22Pn4766X+wZwYBYJqRmY1RBNrBP9LoniJqYpGGycbFTbUu6h2B1A12k?=
 =?us-ascii?Q?fMuT7ueg9JL9kgMJ0/iHWkihNK6z1ReG9qa6A5NpY8wOEivE2VkwJ62Jkr1C?=
 =?us-ascii?Q?ZI2UvAEqk3+kXxk2tJRzMSYNkTpjkuWbPMNonJOwvmsQwNr1Y8n73VIKQWjR?=
 =?us-ascii?Q?GKcnswCk2/OfMIanvg0rhoaWA/tiO7YuvLC4LDrM4AMHe21QjyEXYAxfeRj+?=
 =?us-ascii?Q?x5uuB2yZr2AyE6njPxyyqmxBXKjBNSO0pY873AhasxUEcGWszRz0DkuTxxFf?=
 =?us-ascii?Q?uXjLT6PMvliy97tKvy1ne3XY9q/F9NoY+x9b6cuiIPMwM60BLWuvTRcShuri?=
 =?us-ascii?Q?xtlJpJLaBBdhZIOXcIBZsHQUSzL5Atyvb1qF2PW5b4+yKMCmDF3o+dog4cOD?=
 =?us-ascii?Q?4xwN38+A54OTIgzosTjHBVT+lV0qrdM/YNHujg6l2FLvJ5GA8ESe/f4+R91n?=
 =?us-ascii?Q?+7xjeT/JxjGgX2CNlupUuGvZYv0g1YCs0x6vg2lQUWsF5OAZbP+xzmyLMIPC?=
 =?us-ascii?Q?pNqpQ5FfMOlrgL5KCZAVl5Hx7pvtWIUrnUg9gRSLJUhp+TkcM1k8sAP8wQzF?=
 =?us-ascii?Q?M3jXL3JUTNBIveDfQNUbnL9cWNhHZ9yEWLLDeCo3qGONMup7GEwlHE6jZcpj?=
 =?us-ascii?Q?ghUG30czbBcZ768y5/oZDCwFSBHaxQ7EYyEjZ1ih9AsfvrjRy5hbH6bLoY8d?=
 =?us-ascii?Q?1wMsCytA4Q=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc619a1f-32c6-49d3-1ff8-08df5085b2e5
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:05:27.3232
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4IzwiZ9I3hy2S0lNHUfn82LRpGen/R1JYRSVg0d+u49RrZN/2196QmZfRoSoi9YUFMWcnaPnuPkjp+b9ULxoJA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4143

From: Daniel Jurgens <danielj@nvidia.com>

Classifiers can be used by more than one rule. If there is an existing
classifier, use it instead of creating a new one. If duplicate
classifiers are created it would artificially limit the number of rules
to the classifier limit, which is likely less than the rules limit.

Signed-off-by: Daniel Jurgens <danielj@nvidia.com>
Reviewed-by: Parav Pandit <parav@nvidia.com>
Reviewed-by: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
---
 drivers/net/virtio_net.c | 50 +++++++++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 16 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index e9caed7f0ef66..43c3e6750ad01 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -32,6 +32,7 @@
 #include <net/ip.h>
 #include <uapi/linux/virtio_net_ff.h>
 #include <linux/xarray.h>
+#include <linux/refcount.h>
 
 static int napi_weight = NAPI_POLL_WEIGHT;
 module_param(napi_weight, int, 0444);
@@ -5800,12 +5801,13 @@ struct virtnet_ethtool_rule {
 /* The classifier struct must be the last field in this struct */
 struct virtnet_classifier {
 	size_t size;
+	refcount_t refcount;
 	u32 id;
-	struct virtio_net_resource_obj_ff_classifier classifier;
+	struct virtio_net_resource_obj_ff_classifier obj;
 };
 
 static_assert(sizeof(struct virtnet_classifier) ==
-	      ALIGN(offsetofend(struct virtnet_classifier, classifier),
+	      ALIGN(offsetofend(struct virtnet_classifier, obj),
 		    __alignof__(struct virtnet_classifier)),
 	      "virtnet_classifier: classifier must be the last member");
 
@@ -5893,11 +5895,24 @@ static bool validate_mask(const struct virtnet_ff *ff,
 	return false;
 }
 
-static int setup_classifier(struct virtnet_ff *ff, struct virtnet_classifier *c)
+static int setup_classifier(struct virtnet_ff *ff,
+			    struct virtnet_classifier **c)
 {
+	struct virtnet_classifier *tmp;
+	unsigned long i;
 	int err;
 
-	err = xa_alloc(&ff->classifiers, &c->id, c,
+	xa_for_each(&ff->classifiers, i, tmp) {
+		if ((*c)->size == tmp->size &&
+		    !memcmp(&tmp->obj, &(*c)->obj, tmp->size)) {
+			refcount_inc(&tmp->refcount);
+			kfree(*c);
+			*c = tmp;
+			goto out;
+		}
+	}
+
+	err = xa_alloc(&ff->classifiers, &(*c)->id, *c,
 		       XA_LIMIT(0, le32_to_cpu(ff->ff_caps->classifiers_limit) - 1),
 		       GFP_KERNEL);
 	if (err)
@@ -5905,30 +5920,31 @@ static int setup_classifier(struct virtnet_ff *ff, struct virtnet_classifier *c)
 
 	err = virtio_admin_obj_create(ff->vdev,
 				      VIRTIO_NET_RESOURCE_OBJ_FF_CLASSIFIER,
-				      c->id,
+				      (*c)->id,
 				      VIRTIO_ADMIN_GROUP_TYPE_SELF,
 				      0,
-				      &c->classifier,
-				      c->size);
+				      &(*c)->obj,
+				      (*c)->size);
 	if (err)
 		goto err_xarray;
 
+	refcount_set(&(*c)->refcount, 1);
+out:
 	return 0;
 
 err_xarray:
-	xa_erase(&ff->classifiers, c->id);
+	xa_erase(&ff->classifiers, (*c)->id);
 
 	return err;
 }
 
-static void destroy_classifier(struct virtnet_ff *ff,
-			       u32 classifier_id)
+static void try_destroy_classifier(struct virtnet_ff *ff, u32 classifier_id)
 {
 	struct virtnet_classifier *c;
 	int err;
 
 	c = xa_load(&ff->classifiers, classifier_id);
-	if (c) {
+	if (c && refcount_dec_and_test(&c->refcount)) {
 		err = virtio_admin_obj_destroy(ff->vdev,
 					       VIRTIO_NET_RESOURCE_OBJ_FF_CLASSIFIER,
 					       c->id,
@@ -5955,7 +5971,7 @@ static int destroy_ethtool_rule(struct virtnet_ff *ff,
 				       0);
 
 	xa_erase(&ff->ethtool.rules, eth_rule->flow_spec.location);
-	destroy_classifier(ff, eth_rule->classifier_id);
+	try_destroy_classifier(ff, eth_rule->classifier_id);
 	kfree(eth_rule);
 
 	return err;
@@ -6138,7 +6154,7 @@ static int build_and_insert(struct virtnet_ff *ff,
 	}
 
 	c->size = classifier_size;
-	classifier = &c->classifier;
+	classifier = &c->obj;
 	classifier->count = num_hdrs;
 	selector = (void *)&classifier->selectors[0];
 
@@ -6148,14 +6164,16 @@ static int build_and_insert(struct virtnet_ff *ff,
 	if (err)
 		goto err_classifier;
 
-	err = setup_classifier(ff, c);
+	err = setup_classifier(ff, &c);
 	if (err)
 		goto err_classifier;
 
 	err = insert_rule(ff, eth_rule, c->id, key, key_size);
 	if (err) {
-		/* destroy_classifier will free the classifier */
-		destroy_classifier(ff, c->id);
+		/* try_destroy_classifier will decrement the refcount on the
+		 * classifier and free it if needed.
+		 */
+		try_destroy_classifier(ff, c->id);
 		goto err_key;
 	}
 
-- 
2.49.0

