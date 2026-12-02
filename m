Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223915;
	b=cLKR/CiEV2y94MgCMHsLDa9UNvdDvWhClC7zK9HKrzh6qtF8byhRoVyk2jSjw9gC7rWi
	 6X2dbjafi4kNnu80o08VA6sbwEozeTjeSv6lfXSWrUtnBvCnPagUedb0PMYbCcSpE1oSv
	 kdSf+kosa/D9lzINh3KQ7E2VNbzrEmwCj81Z88SjxcrJnCNkmTPjqRAScSSa2CrNU8Uz2
	 2ivKtcCIWddFhYs/Kex5kbrPB731kak4NtzNyifWx/ZH6bXMPGi+ri+LNfQ1FQfQR524U
	 27dskju0lqFniH4FX4vQleO21ZL4pk5h5uefVJK42Ft34igasxgDL8sEiRRtSI/PALg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223915;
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
	bh=B+Y3ZQqGHuAKz5Oh/RzIw+333pTcbCKyJafQQC3+jX0=;
	b=S8qgsU8qzgq342xlRFTA+MN3iFgzSBRRugPcWYSYzcU2wb+3qmVqGV+b0GODBkxWz/7+
	 Vjk+pHFhwmTXxoY2wlSq7vQJOQ5MT455a7Bsoq1wS4JsgWWb907ysqCCMsKWOP9B0ZFH4
	 lCgwVooW5i+oMNK0fWveA83DAEClJaMYjdmjgnGv9A4oNx1CBK3kkC73YaLCjB7yHRIGr
	 jRBP2ClLkGgYhyTDJ/7h8zndXaWHpLhAzVeNmjJ6qXHTgleuNQHzU5M6+AxhSlU4apwni
	 MkJ5m9SRYwpJOGiuQ7MPqM8aZ2Iy5dJB5zhVZ2tRZ8chHLy3Jnwfa7XtZvrK7XhieMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="L/aPiFmk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.21
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010021.outbound.protection.outlook.com [52.101.56.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2621B606A32D
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 15:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2621B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=L/aPiFmk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KdtFw4EmoloFtuEm3sLxGh2UbWCQjEr0Pwu8C5XEjQD2fl3SAjy9kIJRgkmbVE7ITWK5vKFMl5ETfsypRrM+uf6MeZcBpfJXLCXCWhwcOCIpsJI1yyjbwh8YAqFz3BDgEXB/nUxlGCN4KXllHR5Fd+zYzUnx9tFPOlNddAeOhWxQmNPQ/1xGW6NWbwDodZ+3FUw8ZbFUR2F1/SVq8WiiS7DI8NZRBxBr5WTMhveHDeZENf6C9/qfhdbA8mAtEXR1dpl9gYrv0aIPGyeHRHf9x+Dra3gzat+djYze/AOxjvxgOePN5BlUATjGSBEK2QHUuVpyQcO7X0q9J8mvXvawuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B+Y3ZQqGHuAKz5Oh/RzIw+333pTcbCKyJafQQC3+jX0=;
 b=MUB2xePUifjHbCQBj2kZGQUKtMGRSckZD3vAvay7sQNP43qGmoWcMaqd0BrBdvBuKmJXkMG5ADBN8QUMJC8/bdD26Ssj92h7hcYM81fcDON4MepFNdVZouCIGL2yKXXaxzNQbbc99Rp1dSrmUyOE4wIaMHQc4NKjEYuvsJq4Y52lO05WB6E3fIH35LDlIrn7gMd7+dK3M7FfxbhClzGIomNmbwysQYPlYEgbXCfBeYFfso3AMBaxCBkX0waQ3d66gxPcNcSy+n7R2A9fGsQs0oqgtlWqLB4NvnvuS3eXiGekftAh941hDCwRM7PuMJ1CES0z8LpPGU2jBDxwqw/jmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B+Y3ZQqGHuAKz5Oh/RzIw+333pTcbCKyJafQQC3+jX0=;
 b=L/aPiFmkJkCpyRejUmEorx0I2oLp8bWy3lj8IclsBPFUbQ3/hst9GomGdayhryw88tiv9S1rz7Qk/3c1X5+Dpy9xTL8b9+Q5gxPj87Z1NRrPrUAItRXLGn1WVcy+yH5tMmduqY9cfX5huWYsEtqCrWmzY8dkSE+O5AfLzX97dWgrC1INxijGlD8eWC8QgQX+PIYcPpa59xQycATq6ktF89Xb38/b+f36wA7nu9ICPe88+lHT9nRlAfy/YXs3/JWgEv1G2FifIyViqrWWwHeD8r02Su94l3VeXFTPGciP+1r2lZJK8R1IiZ6X25zMk3yuk14DB95GZUrlegO+tavV1w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by MN2PR12MB4143.namprd12.prod.outlook.com (2603:10b6:208:1d0::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:05:11 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:05:11 +0000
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
Subject: [PATCH net-next v24 04/14] virtio: Expose generic device capability operations
Date: Wed,  2 Dec 2026 17:04:52 +0200
Message-ID: <20261202150502.3350030-5-shshitrit@nvidia.com>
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
X-MS-Office365-Filtering-Correlation-Id: 9a3279d4-e0ee-4772-c416-08df5085a962
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261022105027099003|261022075727099003|261021133027099003|261022115727099003|261021121427099003|261021123027099003|261021130227099003|261021135927099003|261026140227099003|261026135527099003|261022113327099003|261026121527099003|261026130827099003|261028144727099003|261102130727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	IzMh8cr2piZCFtq9P6n/5bJZl/QR1mD4baaNKY/9RNNRE1ZV56CRuoyUuvWKl1q74/PThtfXzHT8FX/4mgXZ1qEIBYvZvQ1cgMFyTJL9MxwM015QqbdXvtfVqN8DfXswoTAG9iMlGVCLtBV8sX2xZ0ZEkQjInm8qs9Nn5Cx7HYywfdQ5Z4nHwTtfcc0c4VD+CgZz2aYq18zzClEm2ejbHcJatuvUd20yF/IqwcbuczgJdpThu4Du9ZD57+6Gj/O1UNBFB8389issLoNJ4PS+jh1EYQCHSzU4N3kAnZp98/TjxqQXQkLZ2pUGxUrztSKEe2UgSvg90euP+kM4SncJ6+7oVVhyhJAk8bF9sbxCLqDhzwuperYwesEQj/dF2/kTX+nIXI4LHDl1VlxtzH4DwggCfJBGhlC/FfJtdROTDkPZCc2WMhC+F6m+9uIffm0DC5PM6aImWn0ArW3oUej5UakCCqE/Y985GKKMrm+tCfzz3oKXvHrXEQhW4ZI5rgjohUb7f+n50xdQHkspsjqOPnYNZ8zrohujJ6Q95Gnu1Eoj/Lh6cQp/FqQwK5qx5ZnpQOTtoC+o6017DBIdzDudmMJ7mKupAhtucyjph3eI4AOrwzDXb9zQ/bDy1OfG0jsyjYqsLKMsyRKRmpUolgA0btgP/jqZ/v2nVy967t6EFIY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021133027099003)(261022115727099003)(261021121427099003)(261021123027099003)(261021130227099003)(261021135927099003)(261026140227099003)(261026135527099003)(261022113327099003)(261026121527099003)(261026130827099003)(261028144727099003)(261102130727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?S1XdN76UCHVpHbEn4gtm1m+p/nQAffy7OsLys+Z5vPVrX30Yvfo158JVZ97W?=
 =?us-ascii?Q?YIgn6hgKKJEXYwVKKkURiw4A/ZvbOoNlx8iSyl5Eu1vh7VIpLNKqvhFbTu8/?=
 =?us-ascii?Q?Np3a67QcvdG60ypIMORUnEAnpGp5Iw5fcCae4SXCzG3GoduSbPLxCuXibCnz?=
 =?us-ascii?Q?y2B6PAqnUswLfcyWI1aye7L10IZj3QgAZycBFyYyUrvQ+izL0HKmDDhZV04q?=
 =?us-ascii?Q?dvGK6pbElOSN0WrLtn8tZ6bHII7bGSj6/zmrTwjDFi473O5rWYrEX4w2ONGC?=
 =?us-ascii?Q?UqiC8I1fgpPCPNBTzt8cuL6mtJANrbjBZCwWGxh6Hu5Em9NG45Fog7PEtTCA?=
 =?us-ascii?Q?7gopDQMwK/vCDEfSF3r2yL4du7HEaSKr96/yPojcU7dpVZJuZkmkZL/qQLdh?=
 =?us-ascii?Q?/gvzK+PCJVosd/1owsqkpT5QFH32twOelFhJXgddpezmIRrcKcyG/93wIoSh?=
 =?us-ascii?Q?v9t/bfCKzJsKJULnBE7ETCsxP5nhJ461zWpoMCLnug/LW7wRJqBvCeXkGwhs?=
 =?us-ascii?Q?FTbMKdyXetkmAoMfg3Y39R5Pw7YBAnRX8ghVfsvC+B3DIaTiJ127iWjxZ2SH?=
 =?us-ascii?Q?8H7yeoinAKerQht8bRgTAexcbTWrcG6OsaBemM9rlTeV2+TlTOvjBCN0Tswp?=
 =?us-ascii?Q?BEfXKGcqGwLU/t/Qm1lxrxEteba08EL5x9aF1rdMHicq4SyLieZgM+KnsLFX?=
 =?us-ascii?Q?fnGoCqlHNDLB7SVS8buCXtPcAbvowfyfMdYBqcE5JELDZDNHOoWVy6jIatLK?=
 =?us-ascii?Q?opRBKmVhpgNLHilq10Xsb7ag62/w4Mwg2YWJeggYuLGiuLRsTNIDBXieT9ZS?=
 =?us-ascii?Q?p6CeGeiQgGcUvQerCxae0nTCOcCOVZZMT0CH/ZNZ9WA7UwENhA3DPm41Vez1?=
 =?us-ascii?Q?T3MGThzizT88ZcU+pSII+s0sQ0L4lckG0/zQBcRkCs2MLiJaziXvLfcx1uzx?=
 =?us-ascii?Q?fuEbGeDQ8B7lx3am1dXuShAp6tFBl9AgZQt+Xm131c0H2u5P7UR3FWMz3TLB?=
 =?us-ascii?Q?sD4TwIR6rmlHmnt61DkFGpzE0egtaQf3z1D1LXKwwiyitg3UsplPlwUugXH5?=
 =?us-ascii?Q?Kxlg+WnOBr2y3KS980ZFyOEeDn1q6pwnH/7oLXOkaVMblUsrkamPZj39ObRv?=
 =?us-ascii?Q?5TwZ7x5BxRFaxNASWSeerfcyvu7q9lUgboCnxd1FfjbKTzqt34iMzOJeuAom?=
 =?us-ascii?Q?bGMQHXYOJ3AExXVjil/9GEGh3OpSUN+fxRIxRRE8IydBHJ7Mb0CL67xXdkMW?=
 =?us-ascii?Q?xDYIw6LZ+2CAdtzxNEGfZpGHuHdv3Hl2S+SlgccGHKxRkCu1hnrrPdRPtp6D?=
 =?us-ascii?Q?4camD4qg5JYhXqhEUc20mLang5i4YQXL3cNcIlW80jJVR4Lw9ZsH1u/DjkHr?=
 =?us-ascii?Q?COQw2ikDmbYEgXMYkeNk8DVtlwP9bwhQ6NF/ZYTO2OFqjnKlgefRHeAXHMfT?=
 =?us-ascii?Q?8Htwgq3BOneYvKRljRwfaSLkgNLb+LMF2XTWO0qoh+L6RFgTnqkjcKNicmKg?=
 =?us-ascii?Q?5F+5jis14pZa9VBqZ76OqMotOrBVYUHhRA8cPdTfEacNbSDQ7dJBEVkfwadH?=
 =?us-ascii?Q?ETSbtB90zTf1BOannf/Tguy4vC4e9ZdZuTbPGHmDHmrdJuw3/b75m3EoTvr0?=
 =?us-ascii?Q?+hc7vfAOlddXpiVOcIckvGkw5BSWmbmALACUtZWp6z7HVzkoy6rxamg7aHm9?=
 =?us-ascii?Q?vPcZU6JTzwZb+DAOxm0bOQ6eBR2sskIe3B1C+03uTT3ojDvCC0WYwh2PdLMt?=
 =?us-ascii?Q?8Y9XSregvA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a3279d4-e0ee-4772-c416-08df5085a962
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:05:11.4935
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: u/EWV/sCY5f7POfrAND+VOMJboOJtC4soEYKYxcFX77ZmNaal2q1IjsYGVhPNpPPauWaMzO7lXYel2NUQiWR4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4143

From: Daniel Jurgens <danielj@nvidia.com>

Currently querying and setting capabilities is restricted to a single
capability and contained within the virtio PCI driver. However, each
device type has generic and device specific capabilities, that may be
queried and set. In subsequent patches virtio_net will query and set
flow filter capabilities.

This changes the size of virtio_admin_cmd_query_cap_id_result. It's safe
to do because this data is written by DMA, so a newer controller can't
overrun the size on an older kernel. Since the API does not report how
much of the result was written, callers must zero-initialize the
structure before use. Any portion not written by the device then remains
zero and indicates that those capabilities are not supported.

Signed-off-by: Daniel Jurgens <danielj@nvidia.com>
Reviewed-by: Parav Pandit <parav@nvidia.com>
Reviewed-by: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
---
 drivers/virtio/Makefile                |   2 +-
 drivers/virtio/virtio_admin_commands.c | 100 +++++++++++++++++++++++++
 include/linux/virtio_admin.h           |  89 ++++++++++++++++++++++
 include/uapi/linux/virtio_pci.h        |   6 +-
 4 files changed, 194 insertions(+), 3 deletions(-)
 create mode 100644 drivers/virtio/virtio_admin_commands.c
 create mode 100644 include/linux/virtio_admin.h

diff --git a/drivers/virtio/Makefile b/drivers/virtio/Makefile
index eefcfe90d6b8b..2b4a204dde331 100644
--- a/drivers/virtio/Makefile
+++ b/drivers/virtio/Makefile
@@ -1,5 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0
-obj-$(CONFIG_VIRTIO) += virtio.o virtio_ring.o
+obj-$(CONFIG_VIRTIO) += virtio.o virtio_ring.o virtio_admin_commands.o
 obj-$(CONFIG_VIRTIO_ANCHOR) += virtio_anchor.o
 obj-$(CONFIG_VIRTIO_PCI_LIB) += virtio_pci_modern_dev.o
 obj-$(CONFIG_VIRTIO_PCI_LIB_LEGACY) += virtio_pci_legacy_dev.o
diff --git a/drivers/virtio/virtio_admin_commands.c b/drivers/virtio/virtio_admin_commands.c
new file mode 100644
index 0000000000000..d4bf8c48e1d91
--- /dev/null
+++ b/drivers/virtio/virtio_admin_commands.c
@@ -0,0 +1,100 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/module.h>
+#include <linux/types.h>
+#include <linux/slab.h>
+#include <linux/virtio.h>
+#include <linux/virtio_config.h>
+#include <linux/virtio_admin.h>
+#include <linux/overflow.h>
+#include <uapi/linux/virtio_pci.h>
+
+int virtio_admin_cap_id_list_query(struct virtio_device *vdev,
+				   struct virtio_admin_cmd_query_cap_id_result *data)
+{
+	struct virtio_admin_cmd cmd = {};
+	struct scatterlist result_sg;
+
+	if (!vdev->config->admin_cmd_exec)
+		return -EOPNOTSUPP;
+
+	sg_init_one(&result_sg, data, sizeof(*data));
+	cmd.opcode = cpu_to_le16(VIRTIO_ADMIN_CMD_CAP_ID_LIST_QUERY);
+	cmd.group_type = cpu_to_le16(VIRTIO_ADMIN_GROUP_TYPE_SELF);
+	cmd.result_sg = &result_sg;
+
+	return vdev->config->admin_cmd_exec(vdev, &cmd);
+}
+EXPORT_SYMBOL_GPL(virtio_admin_cap_id_list_query);
+
+int virtio_admin_cap_get(struct virtio_device *vdev,
+			 u16 id,
+			 void *caps,
+			 size_t cap_size)
+{
+	struct virtio_admin_cmd_cap_get_data *data;
+	struct virtio_admin_cmd cmd = {};
+	struct scatterlist result_sg;
+	struct scatterlist data_sg;
+	int err;
+
+	if (!vdev->config->admin_cmd_exec)
+		return -EOPNOTSUPP;
+
+	data = kzalloc_obj(*data);
+	if (!data)
+		return -ENOMEM;
+
+	data->id = cpu_to_le16(id);
+	sg_init_one(&data_sg, data, sizeof(*data));
+	sg_init_one(&result_sg, caps, cap_size);
+	cmd.opcode = cpu_to_le16(VIRTIO_ADMIN_CMD_DEVICE_CAP_GET);
+	cmd.group_type = cpu_to_le16(VIRTIO_ADMIN_GROUP_TYPE_SELF);
+	cmd.data_sg = &data_sg;
+	cmd.result_sg = &result_sg;
+
+	err = vdev->config->admin_cmd_exec(vdev, &cmd);
+	kfree(data);
+
+	return err;
+}
+EXPORT_SYMBOL_GPL(virtio_admin_cap_get);
+
+int virtio_admin_cap_set(struct virtio_device *vdev,
+			 u16 id,
+			 const void *caps,
+			 size_t cap_size)
+{
+	struct virtio_admin_cmd_cap_set_data *data;
+	struct virtio_admin_cmd cmd = {};
+	struct scatterlist data_sg;
+	size_t data_size;
+	int err;
+
+	if (!vdev->config->admin_cmd_exec)
+		return -EOPNOTSUPP;
+
+	if (check_add_overflow(sizeof(*data), cap_size, &data_size))
+		return -EOVERFLOW;
+
+	data = kzalloc(data_size, GFP_KERNEL);
+	if (!data)
+		return -ENOMEM;
+
+	data->id = cpu_to_le16(id);
+	memcpy(data->cap_specific_data, caps, cap_size);
+	sg_init_one(&data_sg, data, data_size);
+	cmd.opcode = cpu_to_le16(VIRTIO_ADMIN_CMD_DRIVER_CAP_SET);
+	cmd.group_type = cpu_to_le16(VIRTIO_ADMIN_GROUP_TYPE_SELF);
+	cmd.data_sg = &data_sg;
+	cmd.result_sg = NULL;
+
+	err = vdev->config->admin_cmd_exec(vdev, &cmd);
+	kfree(data);
+
+	return err;
+}
+EXPORT_SYMBOL_GPL(virtio_admin_cap_set);
+
+MODULE_DESCRIPTION("Virtio admin command helpers");
+MODULE_LICENSE("GPL");
diff --git a/include/linux/virtio_admin.h b/include/linux/virtio_admin.h
new file mode 100644
index 0000000000000..43ea2dbd48b7e
--- /dev/null
+++ b/include/linux/virtio_admin.h
@@ -0,0 +1,89 @@
+/* SPDX-License-Identifier: GPL-2.0-only
+ *
+ * Header file for virtio admin operations
+ */
+
+#ifndef _LINUX_VIRTIO_ADMIN_H
+#define _LINUX_VIRTIO_ADMIN_H
+
+#include <linux/bug.h>
+#include <linux/types.h>
+#include <linux/byteorder/generic.h>
+#include <uapi/linux/virtio_pci.h>
+
+struct virtio_device;
+
+/**
+ * virtio_cap_in_list - Check if a capability is supported in the capability list
+ * @cap_list: Pointer to capability list structure containing supported_caps array
+ * @cap: Capability ID to check
+ *
+ * The cap_list contains a supported_caps array of little-endian 64-bit integers
+ * where each bit represents a capability. Bit 0 of the first element represents
+ * capability ID 0, bit 1 represents capability ID 1, and so on.
+ *
+ * Return: true if capability is supported, false otherwise
+ */
+static inline bool virtio_cap_in_list(
+	const struct virtio_admin_cmd_query_cap_id_result *cap_list, u16 cap)
+{
+	BUILD_BUG_ON(cap > VIRTIO_ADMIN_MAX_CAP);
+	return !!(1 & (le64_to_cpu(cap_list->supported_caps[cap / 64]) >>
+		       (cap % 64)));
+}
+
+/**
+ * virtio_admin_cap_id_list_query - Query the list of available capability IDs
+ * @vdev: The virtio device to query
+ * @data: Pointer to result structure (must be zero-initialized and heap allocated)
+ *
+ * This function queries the virtio device for the list of available capability
+ * IDs that can be used with virtio_admin_cap_get() and virtio_admin_cap_set().
+ * The result is stored in the provided data structure.
+ *
+ * Return: 0 on success, -EOPNOTSUPP if the device doesn't support admin
+ * operations or capability queries, or a negative error code on other failures.
+ */
+int virtio_admin_cap_id_list_query(struct virtio_device *vdev,
+				   struct virtio_admin_cmd_query_cap_id_result *data);
+
+/**
+ * virtio_admin_cap_get - Get capability data for a specific capability ID
+ * @vdev: The virtio device
+ * @id: Capability ID to retrieve
+ * @caps: Pointer to capability data structure (must be zero-initialized and heap allocated)
+ * @cap_size: Size of the capability data structure
+ *
+ * This function retrieves a specific capability from the virtio device.
+ * The capability data is stored in the provided buffer. The caller must
+ * ensure the buffer is large enough to hold the capability data.
+ *
+ * Return: 0 on success, -EOPNOTSUPP if the device doesn't support admin
+ * operations or capability retrieval, or a negative error code on other failures.
+ */
+int virtio_admin_cap_get(struct virtio_device *vdev,
+			 u16 id,
+			 void *caps,
+			 size_t cap_size);
+
+/**
+ * virtio_admin_cap_set - Set capability data for a specific capability ID
+ * @vdev: The virtio device
+ * @id: Capability ID to set
+ * @caps: Pointer to capability data structure (must be heap allocated)
+ * @cap_size: Size of the capability data structure
+ *
+ * This function sets a specific capability on the virtio device.
+ * The capability data is read from the provided buffer and applied
+ * to the device. The device may validate the capability data before
+ * applying it.
+ *
+ * Return: 0 on success, -EOPNOTSUPP if the device doesn't support admin
+ * operations or capability setting, or a negative error code on other failures.
+ */
+int virtio_admin_cap_set(struct virtio_device *vdev,
+			 u16 id,
+			 const void *caps,
+			 size_t cap_size);
+
+#endif /* _LINUX_VIRTIO_ADMIN_H */
diff --git a/include/uapi/linux/virtio_pci.h b/include/uapi/linux/virtio_pci.h
index e732e3456e275..96d097d3757e4 100644
--- a/include/uapi/linux/virtio_pci.h
+++ b/include/uapi/linux/virtio_pci.h
@@ -315,15 +315,17 @@ struct virtio_admin_cmd_notify_info_result {
 
 #define VIRTIO_DEV_PARTS_CAP 0x0000
 
+#define VIRTIO_ADMIN_MAX_CAP 0x0fff
+
 struct virtio_dev_parts_cap {
 	__u8 get_parts_resource_objects_limit;
 	__u8 set_parts_resource_objects_limit;
 };
 
-#define MAX_CAP_ID __KERNEL_DIV_ROUND_UP(VIRTIO_DEV_PARTS_CAP + 1, 64)
+#define VIRTIO_ADMIN_CAP_ID_ARRAY_SIZE __KERNEL_DIV_ROUND_UP(VIRTIO_ADMIN_MAX_CAP + 1, 64)
 
 struct virtio_admin_cmd_query_cap_id_result {
-	__le64 supported_caps[MAX_CAP_ID];
+	__le64 supported_caps[VIRTIO_ADMIN_CAP_ID_ARRAY_SIZE];
 };
 
 struct virtio_admin_cmd_cap_get_data {
-- 
2.49.0

