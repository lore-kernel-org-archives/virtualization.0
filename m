Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822494;
	b=VbazGefNdOd9fuNNo8tmh8bNnP6BUr+yWbLcpb1FyBRddxamX0XljbkSbHvw1kEXqwz+
	 77XJ3Cgo68RHyV6C4gDqIQBFhhfRaxhbp9Cya2pPYnMrkOggje0S6w9RcDUrmz9oGQQ/n
	 CAAW5AM8S+WcOkSd0Mr2RfcCslbSWtz0okayF5iPVy/H+aQCIiiPLRqCOHMPD5Gq/cyTT
	 qqCtpizD9/760lhQ/d8oTkChQOrmh31jtDXjTXy5CmmXZSMKhhyKaoFY2p9wxJsiWdhUf
	 fn5O2+EDMwmZNY7nm5URms0bPiRG93F6oXS8EQ10vav7llHxif5jxHT7pqmiGk+w0/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZXhh1cOYtypPz5w8bcIFdeRjJB35/D5MoZ8+14qqi7M=;
	b=hNxflOqCgLs97YuyA3PD+yoAPTcWHEbrLl86flb66n5s6PEJEZrwVjJBYPdvp1gEW2iL
	 abK9y4rDZ10Y8JkWqBySen8rgAxRRVDoCsf/HnVXrENGudm9ft7MlLZthj7EqC92lUm7n
	 E/ty/dIsRxH7caDi5rwrSn8yhW4LAGImVcpq12OVuM9FlJz5uU4QX5pZk/Z0EkoxY5ntN
	 4+3O/Knwne+X81u8itYVip180nUI5dkUw+I55jGLi/mNimQ9YOB/6XX02IUOiLNfiqXSm
	 MAX8r2MoAEvYKCd/DdUGca+Ptlc+NV67mrMq3bJET4ZHqAsiAX6j/4Caf8FLlB2oFdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ie3YQWrg;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54815606A684
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 03:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54815606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ie3YQWrg
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b8f73b7093so6579097b3.1
        for <virtualization@lists.linux.dev>; Sun, 20 Dec 2026 19:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822493; x=1798427293; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZXhh1cOYtypPz5w8bcIFdeRjJB35/D5MoZ8+14qqi7M=;
        b=ie3YQWrgFyM1uJwk0fKJ5VnTLP3PKKIxw8Sb+iq8hi0eFiBpkODw6TI3xfQ2BJC9O2
         cEVYOYtJAwVXe6RkamDhgWHJVrNUFz7PEtbM0qBQUQpfoWtK7g4KnTyOQQOxc9qMALFM
         tj1bYMDZPJPl68crirgaCOoFZp18euIm7fUbbnNnFozFwI4E9SeLLC5LAMZgomhCv6CU
         HUg9QuDfa3RaHg3EnHHIZJhD6mpWXC4/1or9DVr+YG56znf0dBG3IXaIkr3jZWBgmW6w
         Aj6yF4wgpA/2lzstjxN+GwojtMyLLH256jb3H7Ul7mD7gc7HaZGcgiR0fjG8HTn2EyFB
         xwBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822493; x=1798427293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZXhh1cOYtypPz5w8bcIFdeRjJB35/D5MoZ8+14qqi7M=;
        b=oameZpOY0QFwe33XK+KOMJ2K9C2kOSCiCCNDXEwwt7x0H8vhFZ7Ym9yODht3AOh4Hl
         fkiqVyzmGR0ARLrUvADVISoFLgwLdkvTxHobWDHIaFfaFy1fgEohHQyrIQWbdryTSLfa
         HK7Z1JhjaZDhYfFEav9ou4B4GIEFcLlzVCH7noA5k365hppgA/+n+55+afRtk1zolfQO
         iwCvFwb2lv+0/55MYnYxLADcFA/TSOrhBMuTPtajnCibUXrMMIahHSNvP13ThvX9kP+I
         g8LmYmdrnlfgvMbDhGrBQQ3Ic0eSngTZu/wXlj1V37sZqmHpznFTD8QiCS+w4xtOfQvA
         evaA==
X-Forwarded-Encrypted: i=1; AL+hErGgfEhltKfZ3vXywKhLWgPrbuEh2cKAuGUfiGt3FuiYzol+nvstj0G9WtKYkidcglbNdTlopiLAz2SpFmNAyA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGrdmkyY9kPnepcs6EBJ2eVi9hrSGF5GZfLkA6/33VoeTSfTkNP
	/owpktJ2HS4wwA9wGHEsPSmKvoUGYwb2WjZ++j2ec+7f/mnPpHJXz7ux
X-Gm-Gg: AZFdTZebYOrlZs0piHZa6T43gzlYgxOTmD7k6W6ebDn4SqACY3+QdEbuG8Wh/utqTJz
	/vyKw2V7iSgYMjWTQ2z8g3sfMjUv4ADLWf4E0x6VeKx7jDAz02Uitg4JgP8US4H8g1cb3QukdxN
	PhWPftLtkUULA76BF6QR78Ykl5jo4MavE8ZIdCXQ06+GmBaFddk/dv5nS0sn2u4lFT4NDYceNq8
	o6ncNpnhDRuoIdbx18g7x30gIEqIiAE9WixiNtvQGRihtMgA8nb2dIn7B4dP0mc11GCEVRJAMVj
	QnE0OHy8L0b+nBaP8xOpSPWOWW+m6MDPX39SX+Tw3jEJJH0o2y2+A0F/XkYyCgytxv2XuvATw7S
	U+L3R2VaPAep4r2LH1HUKkz3oZOMwxSHW2pqxt+f7CB506ZIwJ62XmPlmWjLS0cHN6eZsKwvJUo
	yb+8Wg+z77dMCnOyJUFIytn/onpisLLn6PSwC4BEGKPaWP638ieETzjHAU9v5far2JeSOpbOZ80
	QuN7VPVTZd7mmylXq3GjqvSq+xfroU8N4Nit4ViMIWYB0bZxQKfTJhymzvud+dWprtZ1tuW1MZN
	RR8RSW57oDf/QSgEEkirlXQpW+gKZwIn8wSmzf8l5WGfE+TwsPYEcr0irsTKgWGsFBrfob43cCn
	qg17SBIQ=
X-Received: by 2002:a05:690c:a40a:20b0:8b8:fcbc:44a8 with SMTP id 00721157ae682-8b8fcbc4831mr3590827b3.17.1797822493357;
        Sun, 20 Dec 2026 19:08:13 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8ffb5841bsm8437147b3.17.2026.12.20.19.08.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:12 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Yishai Hadas <yishaih@nvidia.com>,
	Alex Williamson <alex@shazbot.org>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] virtio-pci: Reject admin results longer than the submitted buffers
Date: Mon, 21 Dec 2026 03:08:08 +0000
Message-ID: <20261221030809.2623255-2-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030809.2623255-1-jameswidner2@gmail.com>
References: <20261221030809.2623255-1-jameswidner2@gmail.com>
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

vp_modern_avq_done() stores the used length the device reports, minus
the status, in cmd->result_sg_size and checks it only against the size
of the status. A device that reports more than it was given leaves the
caller with a result length larger than the submitted buffers. The one
caller that uses it, virtio_pci_admin_dev_parts_get(), passes it to the
VFIO migration driver as the length of the saved device state.

Record the length of the result scatterlist up to its end mark when a
command is submitted, and fail the command with -EIO when the used
length exceeds the status plus that length; refuse more than U32_MAX
bytes with -EOVERFLOW. Clear cmd->ret and the result size at the start
of every command, because callers reuse one struct virtio_admin_cmd.

The next patch closes the problem in the migration driver on its own;
this one is hardening for later users of the length. The missing bound
was pointed out by the Sashiko automated review bot (link below).

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Link: https://lore.kernel.org/all/178835473869.3394541.13020013369139989380@kernel.org/
Fixes: 704806ca400e ("virtio: Extend the admin command to include the result size")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Not tested: the callers that ignore the result length were read, not
run against a device that over-reports. With this patch every admin
command fails with -EIO when the device over-reports, also where the
length is ignored; I know of no such device and have no hardware.

The public review asked about clamping result_sg_size. I fail the
command instead, because a clamped length still presents bytes the
device may not have written. I can change it to a clamp.

"[PATCH net-next v24 02/14] virtio_pci: Fix sleeping under spinlock in
admin command path" (2026-12-02) moves the completion loop; on top of
its patches 01 and 02 this patch applies with offsets (text only).

Base: vfio next f920bde87fe6. In mainline f9a8dc781b30
virtio_pci_modern.c and virtio.h differ from that base only outside
the changed lines; the patch applies there unchanged.

 drivers/virtio/virtio_pci_modern.c | 22 ++++++++++++++++++++--
 include/linux/virtio.h             |  1 +
 2 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_pci_modern.c
index 922e2df02..8f64e74fd 100644
--- a/drivers/virtio/virtio_pci_modern.c
+++ b/drivers/virtio/virtio_pci_modern.c
@@ -64,10 +64,14 @@ void vp_modern_avq_done(struct virtqueue *vq)
 			 * In this case, set the size of command_specific_result
 			 * to 0.
 			 */
-			if (len < status_size)
+			if (len < status_size) {
 				cmd->result_sg_size = 0;
-			else
+			} else if (len - status_size > cmd->result_sg_capacity) {
+				cmd->result_sg_size = 0;
+				cmd->ret = -EIO;
+			} else {
 				cmd->result_sg_size = len - status_size;
+			}
 			complete(&cmd->completion);
 		}
 	} while (!virtqueue_enable_cb(vq));
@@ -129,14 +133,28 @@ int vp_modern_admin_cmd_exec(struct virtio_device *vdev,
 	struct scatterlist *sgs[VIRTIO_AVQ_SGS_MAX], hdr, stat;
 	struct virtio_pci_device *vp_dev = to_vp_device(vdev);
 	struct virtio_admin_cmd_status *va_status;
+	struct scatterlist *sg;
 	unsigned int out_num = 0, in_num = 0;
 	struct virtio_admin_cmd_hdr *va_hdr;
+	u64 result_sg_capacity = 0;
 	u16 status;
 	int ret;
 
 	if (!virtio_has_feature(vdev, VIRTIO_F_ADMIN_VQ))
 		return -EOPNOTSUPP;
 
+	cmd->ret = 0;
+	cmd->result_sg_size = 0;
+	cmd->result_sg_capacity = 0;
+	if (cmd->result_sg) {
+		for (sg = cmd->result_sg; sg; sg = sg_next(sg)) {
+			result_sg_capacity += sg->length;
+			if (result_sg_capacity > U32_MAX)
+				return -EOVERFLOW;
+		}
+		cmd->result_sg_capacity = result_sg_capacity;
+	}
+
 	va_status = kzalloc_obj(*va_status);
 	if (!va_status)
 		return -ENOMEM;
diff --git a/include/linux/virtio.h b/include/linux/virtio.h
index f923e42cf..4ba704b6a 100644
--- a/include/linux/virtio.h
+++ b/include/linux/virtio.h
@@ -139,6 +139,7 @@ struct virtio_admin_cmd {
 	struct scatterlist *data_sg;
 	struct scatterlist *result_sg;
 	struct completion completion;
+	u32 result_sg_capacity;
 	u32 result_sg_size;
 	int ret;
 };
-- 
2.43.0

