Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796560776;
	b=ExRzhBnLoy6bEaT27hEtGiVaaWAscQu+eAbarA6uH0sZbK5fZPMN9ppGqE22WB2y7BCl
	 KhN7VJFjW9WI0K5TI2w+yH6AuRvrPpLbt/rvuapPBuS6ibO3NVME1KhqPBdifD4t1rqLS
	 6qNwh7NBm3x0xG93PldnMJKcXm4JX+vmd7P1Ppe1kx8rfFQZKciXLNu7/SQaMY2NIatkg
	 +us7zIUfP9uur9Pj940t4p3yiiy5pe1IX5YDKvAj7kWFrAq69zHwTNYuIJ9z4MfJJJa+R
	 N3U9LNsutnebGVDaHMFi2pRcYLweKXzgoneBboxv936L67iiTecY/4FZ0bW1Bkf0JMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560776;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=5cF1O0JdAjbbhC12qkh4tfUlWMN+R+pAc3z9/PtNxVY=;
	b=4FKM1gfWs/a40BI4YfgPiS+Qcr+TvFHpHduuZ1nHvSb8mYty/KkB9qJpcTF1vKLedMsJ
	 52yGyUFCl5lhCHsDIuUwFRpa2xBCm9zSaaa0O5GS/553FqSOYrewb4+kAPNHwgzvJqXOR
	 gr/ucGFIDVw7kFM997B8pGUsoNBKrbp9GgXSjf06pChCmHnUrCafDDAuRWgHnzF8CfpoF
	 8PBbHLRSFY/0MqnZSZHfa61yG1zz3bYcWXZDq19ledCG8uDte8tKX5EFoGrIIn4txtIlw
	 9KjRrJjCV/y8xJASNU8XjCcrD4dCor80BKqsQQGx4uVYNQ6GlVAJoJxMHePU9b2zoIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IeQmBd+d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.27
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010027.outbound.protection.outlook.com [52.101.85.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF23606A689
	for <virtualization@lists.linux.dev>; Sun,  6 Dec 2026 12:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF23606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IeQmBd+d
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Whpvfm1UleXGAH1GiKF2j1T7EJ8PbvvU6+DvliOnJtU99kf6pK+fhHkR875n4kzil7lRvOI2jFLtCHWoepdsdatnCASwjHYUYD4jklgwqZSuvopN+O7OrvU4hXPS/7DVdyOhrSBGw0bMyBOZUc9nt16ughhLyw9XWlqJJpdLBvzPRDNCen4PP0L6eNf97MjUcN2TW1GyR3cN+Z88bM3bDdbITKBizgRn4gaBMgxsIW0lcH0cwFlbgNJV17r5EhaaiyyOQQXUWvaNhvGer8W2bLmyqYS3j7h4BxgbZlQ3TawURaGYIW2fOcilXHHRqTfK2tHbRiOBeBd/7V7pZnAPvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5cF1O0JdAjbbhC12qkh4tfUlWMN+R+pAc3z9/PtNxVY=;
 b=PSOCP3prDDcx+vZTaOdPOTnDvTjgLdLBeLoy2R604L4tKdTaZ4zhAIht+sysfqDkzR3oxs4nkZYnoV+L711Dzs4pMntn/16mXeucvOpwFqevosWDAFSmvELJn5VngiKx2G++vTYvJtlIQgex8f8Kvx8z2XgMev9+83ocj7obNKwRd6MQiW9rNWRZPwy14h7x2NHjvSDzOcpnmunAxuFHzkWTrBk7XtWvjZgoXTvmcanLdlP+H3uXukSbFcCGzzb2Bdu7aODl6D1iGnELqqjfUkcPGgTsnyAgfhXeHVm9lpidgPFWUCrVyogXXt0QDBVCl77yq6MGpi6BXNsW88pZrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5cF1O0JdAjbbhC12qkh4tfUlWMN+R+pAc3z9/PtNxVY=;
 b=IeQmBd+d0n+4L0ySM48NBRhm6ghOSKTroMRyXLLbYtlSLOTZJe6Z2EgCm/i4dRVi+fjS4EYIRknfr6ty4SyMKV5ZbOgT8BHbfnPj07uMcoBZLeuijbSPNKicKMszt4nR7kyTNIsLRAUAPFpSA7kszs9d31LpA9KsE3nUB67KVx99pcJNmxuMKy5sd+hGqxDqO1VCz2qxUS76VBLZEYJUhl9vQpRZcJr2ZbHm8r35U2eFkzuCE3LAcM9PsXrp9fiQgxd60ge8km5TQa60H+dXCPZ/NcN6GBa9k7H/Do/xJfMrb2Lav7DjoVMeRdi97DiVJuBfTzn9oAgwiv10G7EYGw==
Received: from DS7PR03CA0189.namprd03.prod.outlook.com (2603:10b6:5:3b6::14)
 by LY0PR12MB262873.namprd12.prod.outlook.com (2603:10b6:404:229::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 12:39:31 +0000
Received: from DSM2EPF0000000A.namprd02.prod.outlook.com
 (2603:10b6:5:3b6:cafe::52) by DS7PR03CA0189.outlook.office365.com
 (2603:10b6:5:3b6::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 12:39:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DSM2EPF0000000A.mail.protection.outlook.com (10.167.23.4) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 12:39:31 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 04:39:19 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 04:39:15 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
	<linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
	<linaro-mm-sig@lists.linaro.org>, <mhonap@nvidia.com>,
	<linux-cxl@vger.kernel.org>
Subject: [PATCH v2 4/9] vfio/pci: Refuse ioeventfds at an unaligned BAR offset
Date: Sun, 6 Dec 2026 18:08:38 +0530
Message-ID: <20261206123843.1727988-5-mhonap@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206123843.1727988-1-mhonap@nvidia.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000A:EE_|LY0PR12MB262873:EE_
X-MS-Office365-Filtering-Correlation-Id: b249444e-bb04-4f05-cc26-08df5395f999
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|22082099003|10067099003|56012099006|260925021911599003|260925022911599003|260925021311599003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261026121527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	aX2xcoBfWPyx0Jb7rrJnYzmo73LrqloWyDKE/HLPPDN1IhACLJy48GZum4AfZIE2iJh87j5IjxohZdsP8JhAWWkphQFbcS0E9isAtmk6JHlM3muUGJVrcaOZoFGOHQxttr+lkP9cC5r0WlXpdlgDL9tzxITDRWwdMkRgJxnewcNRec/fwAxqpHEtQq0nQnYcqKwLthfBeVqqbMPJvtnGgpY/hwN7QzQldU9C/JTm+52CR6WfexffFGbpcP9KaNQAbrvax51ru13KF0FPweV/ut0eyvT3ETf9sisPdhDBTZDUJT0AQ/3Ejzp8C98s4377yIm2CZYHKBsmuxtcqlXlPi+RnXSMTLH8uwthcAOVarchAdLyDZULohsEirmK1+Xk5HmK8xpwe4i5rlDLrZvuIkh10qaVQ8cP/X7m3hPy+jmfQ5HreuG3du42eXNBFPsbDWsIqO7+SkCzSCdR3EMyo8Y4e79NOl/8mqNzouuuje4OzPJ9a4ouIlHfh8vx2ZaXY1trArEbVE3DeTv1CrFJcBeRHCKZ6sM6dsGs5B1dfZQdc2kydUQpoW61u2hf7T1akohwZpf4dfXSm1N74G+eKeQRD1GH/s+EOF7V0jdue1URSvkTDcUrNeDSPQJNYMCA7oQI0xbbYB8U5G0Gn22jNVuGH8DIdAPOHNVgA5vapFDCFMvtrQxIKCWJGrmXimrdLUrqcBMXizpK9ec09Q/UPQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(260925021911599003)(260925022911599003)(260925021311599003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261026121527099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	V0/6zkMf8lOiug8ITKVzi1VXB/ahgp4Cmo5AkZCLFqti3sb1B8EWCGSVpN/w/gFYCI1BDWd/7J7W6xmTtQIyBUhPHoIhYP7mR6PwzDNLYVbJldO6t+53zt9yWXk35FiWIlbHRKLAwuvGpiO5mpCKrmu3NwPoM9O8cs6l3URNLbwwhOyJzrZ1Q4eCmWlGZ8bpKf5r2YNUj7lyW8bVVqUn8HeSK2D0wsVL305r7OAZx7wFcT/xUwhFU+1VbPr/XBT/S3kUlsgQj3y4LzNvWFjUjCVF6jNRWohtrrtEZHklPthqAOkjcV9iM+rsmeXUtEUStNDETRyLNnioYdAMwPCHEfjf7fydY1IKAgKebWTnvgtXa/Lp9Qiwi+nLLB3dpy879Y+QgZ8HWT9dHsug8s+17wBDehQ9yiTwv/kTJd0T82Owi1K0k7hHGCAXMT8ktWy4
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 12:39:31.1351
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b249444e-bb04-4f05-cc26-08df5395f999
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DSM2EPF0000000A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB262873

From: Manish Honap <mhonap@nvidia.com>

vfio_pci_ioeventfd() does not check that the offset is aligned to the
write size, so an ioeventfd can make an unaligned BAR access, which
vfio_pci_core_do_io_rw() never does. On arm64 an unaligned access to
Device memory raises an alignment fault.

Refuse an unaligned offset with -EINVAL.

Fixes: 30656177c408 ("vfio/pci: Add ioeventfd support")
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_rdwr.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
index df8848087681..5cd033b78093 100644
--- a/drivers/vfio/pci/vfio_pci_rdwr.c
+++ b/drivers/vfio/pci/vfio_pci_rdwr.c
@@ -414,6 +414,9 @@ int vfio_pci_ioeventfd(struct vfio_pci_core_device *vdev, loff_t offset,
 	if (bar > VFIO_PCI_BAR5_REGION_INDEX)
 		return -EINVAL;
 
+	if (!IS_ALIGNED(pos, count))
+		return -EINVAL;
+
 	if (pos + count > pci_resource_len(pdev, bar))
 		return -EINVAL;
 
-- 
2.53.0

