Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822487;
	b=GBuOigSA4X/EW6qWKrKpmSlOcZVjFeN/YszLR3GLfjPr1ox3zTGZciB97Sbp1gP2+mUx
	 +LLVaRr5128pYLkaFh4aSrZ2+29/oLZ66BlKU+E+FCWwN41wbg7vsTyqcyf1bRYL2YWUY
	 JIOn5J9ViVE6IYjOu9Fp6pOCobMuI0Lo6i42aqlMTIveKECYSWb5G8yf2+jbGKyxDrAOW
	 42yIhmf/477G1BI1rMQYYy3J/wwOoRsmVB+9ArpVyEwv3/EI91h4fsDvXjyTl4BdvH0Eq
	 8B8LCK2MeUVjanB09Ljy6sSnWQZdzRwmOBnOOHg9gDQ1Q9HvIKkrWJUwKFx2TqauBRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sl0d6F3Fgmh4Xih5pcdXoVg3Yi9aYR/z4G780UUzhXw=;
	b=0iIDQMx2iVFXtf7NA9V+ZWrrfwspRAjaMhBIaWAPrZX41r+xNcG74gi3W2ssbP0mo9Kv
	 PYTIGvTnFqn88bozbpvtNR41yMEHSBwA7iB691aE0vyaloaD8IK7IOGGUVb+j0NmaERH7
	 cdTaV6R2PO+5hhhIrLKxCQ10yerOYhpNCMJO1UfDHF8vvLZokucBhD5pNtvh5tWXmsJhd
	 tZsg9mZdP5dSAkW8s0YA5VGMRmBfJ4FCsrDkubIp159cYmMLOS9Kala3BEK7koFFp7A/S
	 1gSeOOvV7PZG3NHeaDL5krISuCe1E2tykp5g+wlqAe4R5T3vu3eDbEbjFGrIpqmkthw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ph8I2fUW;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93762606A333
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 03:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93762606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ph8I2fUW
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b903d98bf6so3066747b3.0
        for <virtualization@lists.linux.dev>; Sun, 20 Dec 2026 19:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822486; x=1798427286; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sl0d6F3Fgmh4Xih5pcdXoVg3Yi9aYR/z4G780UUzhXw=;
        b=Ph8I2fUWK5rYb6dpuX4nw7PADI8E1w4IZ5vxUFNx8Qd/WI4e3TOdVeWKNDxAYP4WML
         3sk06k80t+K3m63/EhHZpyOvDiFlvMq8SGzo6jIhjh9X5xOkqc1CtQMhveuoNfOBEmjt
         lfg7NMF79LFNIEumMK/7tsdOy256e4vuONv/RNwmQrJpd0XBnDyP/PdRw063GmFHoaGd
         OdY1sDFumU9gQnExJMMKj85rFD8qL3m0OD1YwL6LQzeIFH7Nd8LuKsNYlC94s7n16iYT
         GCpX+/yNJgcjDwOjnRUckz05jd1iPZSZHPuddZlK0BPjgV0QFxiBeYiSKvKZhcrXrrUd
         A43g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822486; x=1798427286;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sl0d6F3Fgmh4Xih5pcdXoVg3Yi9aYR/z4G780UUzhXw=;
        b=vkUfEU9A/q68pRRX5T8mxjBcwjoWhC8b1gOqScFdnakaPNUhcRT/gVdy3YYHnxbmmb
         GqJOR+NH9ek1mWT4dw5qDKEDMcqxSKGJPzRGT+jn6IG+3tvHZWU1X0tR/tzBXEf6qjyn
         poy1fgpbvSeIf6A6R76UqfdVt1CSO//b4U7iPBfxcVMpOUmSCSCaJOGomZUMdGMnZaLu
         jixwhcaVB8+s3QLwKASnvn/NSlTNNVX/q95XjGrMhGX0x+h8ne5fVs1n1HTStZOMArqt
         q4x2nIhvkGltu6JlUK8wtiYXVNCeFub+JhKy2hQ1mjnPZ2/8fM0Coab2hJHXlSFepKca
         4Svw==
X-Forwarded-Encrypted: i=1; AL+hErGbVyQOafPK8qUG23cK0x0f3K9f8qICNLijSNtRxRsU9Gomdbhp5eVoUMqPjrEi00zDliRbt76CCQGPmSUJ1A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHpJTLpvV5bkz4NFtgKykPUv3e6veBNWlsAdN25b5k901bO8JEP
	L7KnErLvBl3+ZvxlJUC0DMR/CIPGS6xBpsfFZCBCFMQySIHCyNggG8B5
X-Gm-Gg: AZFdTZcKHkAz/rn3W0Z4rbd8Fh7jYpaw4qZbixe6emvu0Yb2G0x8lIHIMIvTw1AH9F4
	hXQOv5NLMZttGeneQ/zETIFxFofNb4RlHB07hMaUs3RopwVCfTJHF22dGJ4nWdv9LmmEGPMuXyI
	b0l05Nts/HNynHj3ItAIrwmCLK3smHLEYNryboF+ML6n5zBwXewqlOBMZx5Yz3ZrDWDy9TjP8jp
	kudIPJZa/kR5orHD0Cg9HFA9R04t1VJhEz+PIQC/VlQ1W+gALTEVYTf1tRt7GGZ39PXdgzDUhku
	p7KNNYn+b0h1XBRrnhEU7anxlYn9Sj05icdXffYU7kbn5X1KtjoiVm8mkguUFyA343dLzZOIACU
	zKWnT9+ifjeEzI9td/8uKgikr/zjQrEJWG4Hc5DCc6BhMBs0iZdebN+3X/fUX3nGNHxBLy189MF
	sMGJuKzCJ4v1d+jWoIEtRPQHUHZ5Us9ZiWzorIGQXtfrXVAO8qyOG2gPcc9SfM7R3KYVD52AywE
	E5BfRAgtCD/uBWrUMP+2MIfjdBXYpz3y4n+gQ62V1p5lbj6UwAXYGjZOvoAcgEscPZofCokXUNH
	K2CWkuDEK33Qehc3PSUpNmzmEvl3qR5qgM08mjno09sSY7fTIAgth38wNTnv9JxC9mhaJlaCmQ1
	J4PfdlA==
X-Received: by 2002:a05:690c:a401:10b0:8b8:fd84:4e59 with SMTP id 00721157ae682-8b8fd84532bmr3778767b3.51.1797822486490;
        Sun, 20 Dec 2026 19:08:06 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e84891sm28032177b3.16.2026.12.20.19.08.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:06 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Yishai Hadas <yishaih@nvidia.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] virtio-pci: Return -EINVAL for a reserved admin command status
Date: Mon, 21 Dec 2026 03:08:05 +0000
Message-ID: <20261221030805.2622669-1-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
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

vp_modern_admin_cmd_exec() returns -status for an admin command that
completes with a status other than VIRTIO_ADMIN_STATUS_OK. The status
is a 16-bit value chosen by the device, here the PF that owns the admin
virtqueue, and above MAX_ERRNO -status is not an error code.

The virtio VFIO migration driver passes it to ERR_PTR(). With status
0x8000 for VIRTIO_ADMIN_CMD_RESOURCE_OBJ_CREATE, IS_ERR() is false and
virtiovf_pci_step_device_state_locked() uses ERR_PTR(-0x8000) as a
pointer in the VFIO_DEVICE_FEATURE ioctl that moves the VF from STOP to
RESUMING:

  BUG: unable to handle page fault for address: ffffffffffff8000

Only reserved values above 4095 fault. By reading, a reserved value
from 1 to 4095 comes back as an error code with the wrong meaning.

Return the matching errno for the six statuses the specification
defines, using new uapi names with the specification's numbers (on
Alpha, EAGAIN is 35), and -EINVAL for every other value, as the
specification requires for a reserved status.

Status 0x8000 faulted the mainline head of 19 December 2026 in a QEMU
guest with an emulated PF/VF and a test device model, and returned
EINVAL with this patch; status 22 returned EINVAL on both. Not run on
hardware.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: 92792ac752aa ("virtio-pci: Introduce admin command sending function")
Cc: stable@vger.kernel.org # 6.8+
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Not tested: status values other than 0x8000 and 22; the save and
mode-set transitions, which by reading pass the value to ERR_PTR() in
the same way; a build for Alpha. The runs were on mainline
a7074f67f842; the two files changed here are the same there as on
f9a8dc781b30.

Stable: the negated status is returned from v6.8 on; the page fault
needs the migration driver, in v6.13 and later.

This patch is independent of the series "virtio: Do not trust the
admin command result length" and applies with or without it.

The test code and the logs are available on request.

 drivers/virtio/virtio_pci_modern.c | 28 +++++++++++++++++++++++++++-
 include/uapi/linux/virtio_pci.h    |  6 ++++++
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_pci_modern.c
index 28ccb2130..5b3a4fd77 100644
--- a/drivers/virtio/virtio_pci_modern.c
+++ b/drivers/virtio/virtio_pci_modern.c
@@ -123,6 +123,32 @@ static int virtqueue_exec_admin_cmd(struct virtio_pci_admin_vq *admin_vq,
 	return -EIO;
 }
 
+/*
+ * The device chooses the status. The virtio specification fixes the numbers of
+ * its error statuses; they match the generic errno values, but errno values
+ * differ between architectures, so translate each one. A reserved value must
+ * be handled like VIRTIO_ADMIN_STATUS_EINVAL, and callers turn the result into
+ * an ERR_PTR(), so never return a value outside the errno range.
+ */
+static int vp_admin_status_to_errno(u16 status)
+{
+	switch (status) {
+	case VIRTIO_ADMIN_STATUS_ENXIO:
+		return -ENXIO;
+	case VIRTIO_ADMIN_STATUS_EAGAIN:
+		return -EAGAIN;
+	case VIRTIO_ADMIN_STATUS_ENOMEM:
+		return -ENOMEM;
+	case VIRTIO_ADMIN_STATUS_EBUSY:
+		return -EBUSY;
+	case VIRTIO_ADMIN_STATUS_ENOSPC:
+		return -ENOSPC;
+	case VIRTIO_ADMIN_STATUS_EINVAL:
+	default:
+		return -EINVAL;
+	}
+}
+
 int vp_modern_admin_cmd_exec(struct virtio_device *vdev,
 			     struct virtio_admin_cmd *cmd)
 {
@@ -185,7 +211,7 @@ int vp_modern_admin_cmd_exec(struct virtio_device *vdev,
 		dev_err(&vdev->dev,
 			"admin command error: status(%#x) qualifier(%#x)\n",
 			status, le16_to_cpu(va_status->status_qualifier));
-		ret = -status;
+		ret = vp_admin_status_to_errno(status);
 	}
 
 err_cmd_exec:
diff --git a/include/uapi/linux/virtio_pci.h b/include/uapi/linux/virtio_pci.h
index e732e3456..88dab3db0 100644
--- a/include/uapi/linux/virtio_pci.h
+++ b/include/uapi/linux/virtio_pci.h
@@ -240,6 +240,12 @@ struct virtio_pci_cfg_cap {
 
 /* Admin command status. */
 #define VIRTIO_ADMIN_STATUS_OK		0
+#define VIRTIO_ADMIN_STATUS_ENXIO	6
+#define VIRTIO_ADMIN_STATUS_EAGAIN	11
+#define VIRTIO_ADMIN_STATUS_ENOMEM	12
+#define VIRTIO_ADMIN_STATUS_EBUSY	16
+#define VIRTIO_ADMIN_STATUS_EINVAL	22
+#define VIRTIO_ADMIN_STATUS_ENOSPC	28
 
 /* Admin command opcode. */
 #define VIRTIO_ADMIN_CMD_LIST_QUERY	0x0

base-commit: f9a8dc781b306222ea9e46d9128d067befdded7b
-- 
2.43.0

