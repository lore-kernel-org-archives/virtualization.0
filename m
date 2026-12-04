Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381282;
	b=lSl03v2HglvXBPAWZumd+N9HZH+aXLPYWSsVCvmPzq6bR7qsuI3R4n/vSRwTNHvPY3lZ
	 1bWPN7Fn/n0+kNaOfy+gd5vabjsdO2ix/cWpL2w3cIAWZV5mR4yCMoa8WqHsXx1Ee7ayJ
	 CK7LX1wwcczfJnacf7s1ZxUYpEE0B3fODfB7wz60PHe/svUcN4SfPJWUAAdNfV6FRkIJO
	 5ycmhT36sdU7mzZorE+7doGjQ+LLIs1Pekqlm0rjTwtpq+LHriS5rJ21tn3mbiTop5ghb
	 5HKsZk6KDtVy58HW0eFcB+FrQoxbF1XCF22BoP8OaesccXE5N3gcwc8Zch4D6aLNqFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=SDhj07Vlx9Y8hroLc5YL/Nzs8YvJxTax+iJoOqoBEfw=;
	b=GM/dxE7tOz9lEMeJlHAN9OGOt2Xo1i4IbXCaFfFRezGuPnrQOmA/arDMaChqElXPhjIL
	 srhNk35LegUPnS+vtLDpjL3rmmp+Zz/xgg5Vg0G3gndmeYYfiVi8zwuiKuqay2S1zfOJm
	 8D81vmJUvCUVuinqJQDZY3y+xVHPP08V1GchtbO2b5XlcOpYe1y2axh76A1M/A1LB5suT
	 OHjnOgnNgM+ds4XGtvd2dOa+ed0PCD0fHk728lXSV1M8+z0/OkRZi2+jodRs/Hx/aDlrw
	 8rkXoVX3R9LjNTL9rgRHiTncY+2GW/NjV0Dks5sTu9ELpswTB1mmftuAI0Cer/+gUeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HhrMFCnr;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4313606A69C
	for <virtualization@lists.linux.dev>; Fri,  4 Dec 2026 10:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4313606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HhrMFCnr
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-49412eb1474so307058f8f.3
        for <virtualization@lists.linux.dev>; Fri, 04 Dec 2026 02:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796381280; x=1796986080; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SDhj07Vlx9Y8hroLc5YL/Nzs8YvJxTax+iJoOqoBEfw=;
        b=HhrMFCnrBeL2QtCQqiKQLsD35mUwqNyee8WqVwWQbCYlV8CyKRYZaZYOOQkQavXudF
         lLPhdgTJZGydhh61M8HhF40X3AMCfgxMEiuDJ+uY7+ACh8To0ZgvBmg1h+ZV/aNpGPJT
         NJytbD1RecUjBhQDgYX4tFJ7P7qs/2L94cW76f5WrXxlsYszPvZnkDts7VEJCHtUMCJ8
         n0+tV1eoAI0l1btnlAMAEwDNdxVb52vH5ByCrjHKSO1OtIeXtrYFgloiDdwZDMH7xoxm
         vgBrI4XUs4mrmMulQc5ddvvHLeENeksApgMZF0YugwoeAgC1DKmzGav9eJvj5mlLjrMb
         MKBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381280; x=1796986080;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SDhj07Vlx9Y8hroLc5YL/Nzs8YvJxTax+iJoOqoBEfw=;
        b=t/mFxYXAAapeYxEwKBhvEZhu7OCCpRRwaSTx4aWFVG+X8axqlsj83QIYjzIKWaZOvj
         +3Q2y70nSi9E+fLz62kAwczNEhX7kz1O+bg8wju55/VH8hVBtsMgm+6s9ZYYVwLia8Qb
         Rav30nPlUsa54xb0a2HVG0TOFdlHGPuPXuTkQUmV2u7LFERJkMNosBUvUJn3JXqSCA33
         FcxqIAanMXw6q1RQviSqhueGG1uwtvk2MrN2+ZMk7VqLkcTbrwG79i3uRvsV53+lInMY
         Me77TQ6zN2MSuJwn8owb0wJA7GyLt8wDbRbsEXJc+xuysX8kAH5k7Mu0BblQ8tedfjlf
         A9+g==
X-Forwarded-Encrypted: i=1; AL+hErFXCTnyIFoCrJj58FdqdsjO837Ss++sgel3eid2uy3xGSARTY6T1fN+UW0/Xw8oWy6pngv1QN+f4zXy5TBmXA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9Li1cB0JlO6u527RiBI9PQ1xYyKJMtXkPaw/OoMXwXUdOHzAgG
	W6Cb2FBsjma7yq0P+5OKCSlk4ES+5Ami8/yUOGQrT2e2bJp20zx65JbQQ+x6+Aq1f3Q=
X-Gm-Gg: AZFdTZd3Mlt/xPwbwKfDZXrKwRG/5s4lcFIB3gKnoCiP+zE+Ah64uSFZaI23ywK+Can
	+XHMyVf3z8wXh69OItdxIq8SNCXrA1/LZO/LWczFknuhbHge0Ny8V4VmUEad7o8ZaxxHBbZQI7M
	8zL33fHMmAmlynDpbYCFLNzQa0WDzkIxMjXIyJwaMJQ55+cKMwdj+0YSfygZ/Q/amrM9KOUab3y
	N0Y7Muo9EOnZ9VY3DmXhExQmkkZ181Hc4Bq0ugzwMJ4+Sq11evt+zZ2a4z0jvZUSjC3n7KPP2UP
	yDhLLmeA2X5CHEbuuwHWguJq+mVI7DS0l4BdbIeO5TFUF+yxqYx4LcbBJ1iY6sOyAeL+0fwZ9eO
	U6rdMJj99WEvFBiVZuEB7h930jrS3clIBNOMc8hDqCzuO1MSKMub51GAhFZv/Qy6H/DIB/ZooEp
	wVbWPi0GwV5y+ODTnWYiyAa7DPKrQERM+hztpN7G5bgczD6kKK+WvjVb9CM+O5xJYStfAoRFZOv
	goKDJAFiBwpHBIUlomVN8Is94vbXUd17I5GAnltoSjxF1LrNX4VHL2Rg5cx3CBWe7Sp+8MdhDrf
	4fl9vzDUnaLMah2qLhN2Gl3gljUy5JUqKBIKRtDqk2PVozldCXwh+EDX6V9gy9H6lMicbvKJrvd
	Y8SxAqydFfb75v3sS8KsxAS9DqcqggGU6npsdKQ==
X-Received: by 2002:a5d:5f46:0:b0:4a6:d298:832e with SMTP id ffacd0b85a97d-4d1ec0732a2mr3004294f8f.45.1796381280201;
        Fri, 04 Dec 2026 02:48:00 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d1723b8b54sm4067560f8f.17.2026.12.04.02.47.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:47:59 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alex Williamson <alex@shazbot.org>
Cc: Gary Guo <gary@garyguo.net>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Longfang Liu <liulongfang@huawei.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Yishai Hadas <yishaih@nvidia.com>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Julian Ruess <julianr@linux.ibm.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	Brett Creeley <brett.creeley@amd.com>,
	Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	=?utf-8?q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>,
	Eric Auger <eric.auger@redhat.com>,
	Mostafa Saleh <smostafa@google.com>,
	Pranjal Shrivastava <praan@google.com>,
	Yuan Yao <yaoyuan0329os@gmail.com>,
	Simon Song <xinmengs@nvidia.com>,
	kvm@vger.kernel.org,
	qat-linux@intel.com,
	virtualization@lists.linux.dev,
	intel-xe@lists.freedesktop.org,
	Yuan Yao <yaoyuan@linux.alibaba.com>
Subject: [PATCH v3 07/11] vfio: Allow untainted use of driver_override
Date: Fri,  4 Dec 2026 11:47:25 +0100
Message-ID:  <bdd6d1b83efc62fc44ae0ff2924c9f3af91d0926.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=8781; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=7/czxlnCoXyApEsaGbEnWfG11/HUd4KHBvGWalhkuNU=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrEppHVbUs8VWa24GqAWbens4BNLcjE399ZrYVw xPCQ51bcx6JATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxKaRwAKCRCPgPtYfRL+ Th/nB/0aYqYlti9xOPhg7eNCLIoCZY2LXJGNUrBw1+fzsGdRHxZknvfWGnIWhacto6DWVIRvjmc Bgrc9vOKxGgoq016HEGsVoWYp4e6Nt7gyVDgEtFyZlzSbZFUfxeTKUzaDy4iWBiBTvZ/1b9gyLI SR5IOdnWK/nvy1tQcxd0eOo7sMSrXp2yHq7rqC6DFXnPzbPrzjTLvp4Hiqs4Y/Ub5hlnvr6ADEq aSayYdIQ+vQ84PPXYNcy74Cn7RDkVpjGm9/DCp7S1nIFukxGFrM5zSMRdJk2lXuknPkK10LrBrB QvYZARGEHU/W63wVTLnMyURi4vC3N22s1wSPuvjX3/4oCwID
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

From: Alex Williamson <alex@shazbot.org>

Driver overrides are the standard mechanism for binding vfio drivers
to devices.  With the introduction of the support_driver_override flag
in the core driver struct, it's now required for drivers to declare
themselves as driver_override compatible, otherwise driver_override
bindings will be denied or generate a kernel taint.

Set the support_driver_override flag on the driver struct across all
vfio drivers.

Signed-off-by: Alex Williamson <alex@shazbot.org>
Reviewed-by: Brett Creeley <brett.creeley@amd.com>
Reviewed-by: Mostafa Saleh <smostafa@google.com>
Reviewed-by: Ankit Agrawal <ankita@nvidia.com>
Reviewed-by: Yuan Yao <yaoyuan0329os@gmail.com>
Reviewed-by: Pranjal Shrivastava <praan@google.com>
Reviewed-by: Longfang Liu <liulongfang@huawei.com>
Reviewed-by: Ioana Ciornei <ioana.ciornei@nxp.com> # for vfio-fsl-mc
Reviewed-by: Yuan Yao <yaoyuan@linux.alibaba.com>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/vfio/cdx/main.c                        | 1 +
 drivers/vfio/fsl-mc/vfio_fsl_mc.c              | 1 +
 drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c | 3 ++-
 drivers/vfio/pci/ism/main.c                    | 3 ++-
 drivers/vfio/pci/mlx5/main.c                   | 3 ++-
 drivers/vfio/pci/nvgrace-gpu/main.c            | 3 ++-
 drivers/vfio/pci/pds/pci_drv.c                 | 3 ++-
 drivers/vfio/pci/qat/main.c                    | 3 ++-
 drivers/vfio/pci/vfio_pci.c                    | 3 ++-
 drivers/vfio/pci/virtio/main.c                 | 3 ++-
 drivers/vfio/pci/xe/main.c                     | 3 ++-
 drivers/vfio/platform/vfio_amba.c              | 1 +
 drivers/vfio/platform/vfio_platform.c          | 1 +
 13 files changed, 22 insertions(+), 9 deletions(-)

diff --git a/drivers/vfio/cdx/main.c b/drivers/vfio/cdx/main.c
index 28dc8c825600..fb7679bf92fd 100644
--- a/drivers/vfio/cdx/main.c
+++ b/drivers/vfio/cdx/main.c
@@ -358,6 +358,7 @@ static struct cdx_driver vfio_cdx_driver = {
 	.match_id_table	= vfio_cdx_table,
 	.driver	= {
 		.name	= "vfio-cdx",
+		.support_driver_override = true,
 	},
 	.driver_managed_dma = true,
 };
diff --git a/drivers/vfio/fsl-mc/vfio_fsl_mc.c b/drivers/vfio/fsl-mc/vfio_fsl_mc.c
index 15b05b8c0c90..1603f81e0257 100644
--- a/drivers/vfio/fsl-mc/vfio_fsl_mc.c
+++ b/drivers/vfio/fsl-mc/vfio_fsl_mc.c
@@ -597,6 +597,7 @@ static struct fsl_mc_driver vfio_fsl_mc_driver = {
 	.remove		= vfio_fsl_mc_remove,
 	.driver	= {
 		.name	= "vfio-fsl-mc",
+		.support_driver_override = true,
 	},
 	.driver_managed_dma = true,
 };
diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
index c82c59246a3f..5c56aff8db01 100644
--- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
+++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
@@ -1737,7 +1737,8 @@ static struct pci_driver hisi_acc_vfio_pci_driver = {
 	.id_table = hisi_acc_vfio_pci_table,
 	.probe = hisi_acc_vfio_pci_probe,
 	.remove = hisi_acc_vfio_pci_remove,
-	.driver = { .pm = pm_ptr(&hisi_acc_vf_pm_ops) },
+	.driver = { .pm = pm_ptr(&hisi_acc_vf_pm_ops),
+		    .support_driver_override = true },
 	.err_handler = &hisi_acc_vf_err_handlers,
 	.driver_managed_dma = true,
 };
diff --git a/drivers/vfio/pci/ism/main.c b/drivers/vfio/pci/ism/main.c
index cce3bdf1f070..263b377e87c4 100644
--- a/drivers/vfio/pci/ism/main.c
+++ b/drivers/vfio/pci/ism/main.c
@@ -399,7 +399,8 @@ static struct pci_driver ism_vfio_pci_driver = {
 	.id_table = ism_device_table,
 	.probe = ism_vfio_pci_probe,
 	.remove = ism_vfio_pci_remove,
-	.driver	= { .pm = pm_ptr(&ism_vfio_pm_ops) },
+	.driver	= { .pm = pm_ptr(&ism_vfio_pm_ops),
+		    .support_driver_override = true },
 	.err_handler = &ism_vfio_err_handlers,
 	.driver_managed_dma = true,
 };
diff --git a/drivers/vfio/pci/mlx5/main.c b/drivers/vfio/pci/mlx5/main.c
index ebcc22bcb754..41695d975ad3 100644
--- a/drivers/vfio/pci/mlx5/main.c
+++ b/drivers/vfio/pci/mlx5/main.c
@@ -1456,7 +1456,8 @@ static struct pci_driver mlx5vf_pci_driver = {
 	.id_table = mlx5vf_pci_table,
 	.probe = mlx5vf_pci_probe,
 	.remove = mlx5vf_pci_remove,
-	.driver	= { .pm = pm_ptr(&mlx5vf_pm_ops) },
+	.driver	= { .pm = pm_ptr(&mlx5vf_pm_ops),
+		    .support_driver_override = true },
 	.err_handler = &mlx5vf_err_handlers,
 	.driver_managed_dma = true,
 };
diff --git a/drivers/vfio/pci/nvgrace-gpu/main.c b/drivers/vfio/pci/nvgrace-gpu/main.c
index 5ddec340b73b..946da32c61ff 100644
--- a/drivers/vfio/pci/nvgrace-gpu/main.c
+++ b/drivers/vfio/pci/nvgrace-gpu/main.c
@@ -1438,7 +1438,8 @@ static struct pci_driver nvgrace_gpu_vfio_pci_driver = {
 	.id_table = nvgrace_gpu_vfio_pci_table,
 	.probe = nvgrace_gpu_probe,
 	.remove = nvgrace_gpu_remove,
-	.driver = { .pm = pm_ptr(&nvgrace_gpu_pm_ops) },
+	.driver = { .pm = pm_ptr(&nvgrace_gpu_pm_ops),
+		    .support_driver_override = true },
 	.err_handler = &nvgrace_gpu_vfio_pci_err_handlers,
 	.driver_managed_dma = true,
 };
diff --git a/drivers/vfio/pci/pds/pci_drv.c b/drivers/vfio/pci/pds/pci_drv.c
index cf7e33d4d17b..1fcef987f1b0 100644
--- a/drivers/vfio/pci/pds/pci_drv.c
+++ b/drivers/vfio/pci/pds/pci_drv.c
@@ -184,7 +184,8 @@ static struct pci_driver pds_vfio_pci_driver = {
 	.id_table = pds_vfio_pci_table,
 	.probe = pds_vfio_pci_probe,
 	.remove = pds_vfio_pci_remove,
-	.driver = { .pm = pm_ptr(&pds_vfio_pm_ops) },
+	.driver = { .pm = pm_ptr(&pds_vfio_pm_ops),
+		    .support_driver_override = true },
 	.err_handler = &pds_vfio_pci_err_handlers,
 	.driver_managed_dma = true,
 };
diff --git a/drivers/vfio/pci/qat/main.c b/drivers/vfio/pci/qat/main.c
index 69448fa57df4..8a616f9b6494 100644
--- a/drivers/vfio/pci/qat/main.c
+++ b/drivers/vfio/pci/qat/main.c
@@ -695,7 +695,8 @@ static struct pci_driver qat_vf_vfio_pci_driver = {
 	.id_table = qat_vf_vfio_pci_table,
 	.probe = qat_vf_vfio_pci_probe,
 	.remove = qat_vf_vfio_pci_remove,
-	.driver	= { .pm = pm_ptr(&qat_vf_pm_ops) },
+	.driver	= { .pm = pm_ptr(&qat_vf_pm_ops),
+		    .support_driver_override = true },
 	.err_handler = &qat_vf_err_handlers,
 	.driver_managed_dma = true,
 };
diff --git a/drivers/vfio/pci/vfio_pci.c b/drivers/vfio/pci/vfio_pci.c
index e7c012febe91..fde2c3fc88eb 100644
--- a/drivers/vfio/pci/vfio_pci.c
+++ b/drivers/vfio/pci/vfio_pci.c
@@ -260,7 +260,8 @@ static struct pci_driver vfio_pci_driver = {
 	.remove			= vfio_pci_remove,
 	.sriov_configure	= vfio_pci_sriov_configure,
 	.err_handler		= &vfio_pci_err_handlers,
-	.driver		= { .pm = pm_ptr(&vfio_pci_pm_ops) },
+	.driver		= { .pm = pm_ptr(&vfio_pci_pm_ops),
+			    .support_driver_override = true },
 	.driver_managed_dma	= true,
 };
 
diff --git a/drivers/vfio/pci/virtio/main.c b/drivers/vfio/pci/virtio/main.c
index 123ff5193812..1e02a8fd4a61 100644
--- a/drivers/vfio/pci/virtio/main.c
+++ b/drivers/vfio/pci/virtio/main.c
@@ -222,7 +222,8 @@ static struct pci_driver virtiovf_pci_driver = {
 	.id_table = virtiovf_pci_table,
 	.probe = virtiovf_pci_probe,
 	.remove = virtiovf_pci_remove,
-	.driver = { .pm = pm_ptr(&virtiovf_pm_ops) },
+	.driver = { .pm = pm_ptr(&virtiovf_pm_ops),
+		    .support_driver_override = true },
 	.err_handler = &virtiovf_err_handlers,
 	.driver_managed_dma = true,
 };
diff --git a/drivers/vfio/pci/xe/main.c b/drivers/vfio/pci/xe/main.c
index 7dab3e024aa8..e0ab61f604de 100644
--- a/drivers/vfio/pci/xe/main.c
+++ b/drivers/vfio/pci/xe/main.c
@@ -592,7 +592,8 @@ static struct pci_driver xe_vfio_pci_driver = {
 	.id_table = xe_vfio_pci_table,
 	.probe = xe_vfio_pci_probe,
 	.remove = xe_vfio_pci_remove,
-	.driver = { .pm = pm_ptr(&xe_vfio_pm_ops) },
+	.driver = { .pm = pm_ptr(&xe_vfio_pm_ops),
+		    .support_driver_override = true },
 	.err_handler = &xe_vfio_pci_err_handlers,
 	.driver_managed_dma = true,
 };
diff --git a/drivers/vfio/platform/vfio_amba.c b/drivers/vfio/platform/vfio_amba.c
index fa754f203b2d..2c87caf1b7f7 100644
--- a/drivers/vfio/platform/vfio_amba.c
+++ b/drivers/vfio/platform/vfio_amba.c
@@ -137,6 +137,7 @@ static struct amba_driver vfio_amba_driver = {
 	.id_table = vfio_amba_ids,
 	.drv = {
 		.name = "vfio-amba",
+		.support_driver_override = true,
 	},
 	.driver_managed_dma = true,
 };
diff --git a/drivers/vfio/platform/vfio_platform.c b/drivers/vfio/platform/vfio_platform.c
index a4d3ace3e02d..93d06032cdde 100644
--- a/drivers/vfio/platform/vfio_platform.c
+++ b/drivers/vfio/platform/vfio_platform.c
@@ -116,6 +116,7 @@ static struct platform_driver vfio_platform_driver = {
 	.remove		= vfio_platform_remove,
 	.driver	= {
 		.name	= "vfio-platform",
+		.support_driver_override = true,
 	},
 	.driver_managed_dma = true,
 };
-- 
2.47.3

