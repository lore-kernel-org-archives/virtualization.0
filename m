Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232098;
	b=L39DnDODQ67Snly3R6WS57wjDyhILPB1pToFpN57ByzcjCC3fhRR8erIv2zgpO+Aq2iL
	 5kf+uQYZJYWQncQXsKKz3cqixS9szswnAFxM9DTiwDj1zCHNTD+fNVpeT2Ej5ZYDG3vgT
	 mPwVFNSdzV8vu19uU9WRrc04BghauyalqZQR/30LSv/PaNaQdKOb55UnDusfb6h5kLdHi
	 4nEVf4S/dvd2a9/yiq0Pwmop4j6NZqlgKlENME6XPFr/Bi1t7v7aHDS3Bzt5Ppr/LHT3K
	 v8c9l0hMKqSH2dz+dZu76zMLI7qmQyatAIj2j9+gwsgVvj1GHEPfxr8sR4bBJr19T0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i8HMglPRQwQTo10ynLnlipFCHHpOEPg3I16JgtW9w3s=;
	b=UOz3uoyCQE2L0KZ9Tm+0TIhJTWMj5quD/+i0JtAu0/bSUteVbFGH6IgvQlb+oaHHOIq6
	 m2hkK1HkyCpvjdM4ax8a7g7EomjImwtGKsTquM3H0J3KWO7fwyAgghCp3DTvp4uM1Puyu
	 Yy3uCNfmuE8SHtB/FaIqRQPGVNWCRKsWZAA8NdB0Ou3Z+EDnUQhJJ22cSRNgd4YJdsRtN
	 3QMEb7smsfQl0d4mZqJ/WplPXvW4CRpv9ftZv0CLkSwRtP/DWoO2A3UTkJD5Q++uT6VVe
	 k7oZ0VQo0GTBYDsnfZ/qSYk7kipLB3p+jg5zu9nkrys0rv3NAoip9RXya+2l0lH83Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C6rQo+CU;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6095A606A32E
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 07:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6095A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C6rQo+CU
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f47a869962so12054565ad.3
        for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 23:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797232098; x=1797836898; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i8HMglPRQwQTo10ynLnlipFCHHpOEPg3I16JgtW9w3s=;
        b=C6rQo+CUZwnylwLsge57CoJe6O150b8VPD0Qhj89AIV6gbeZCYMT9YTzJUutuvqD3c
         Wak2CyFOSa0sNOp1xgs52+WFY+/hoI828d1cRr8gsjzYEms2QpwtXom6BJ+Whuuz0TDg
         6GiYH2+8Kgzau2CKzU+RD3TlcMc1mhNgT2BqV+UDgvWMjtUXn+bSpEBXwY57+uXIyKOh
         uztIGY5H1DbY/cIX9cwjSej8H4X5Yk3noCRoZ1Uwp6eDRUtoTebpcMFJ67NeQD3cCyQJ
         N8fuKPsg5DAcXRIBKnPZ8unsnLv4rlykIGIpaDhQDKQDaE5SJoUxjGUC47PsXShc7xNG
         6Beg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232098; x=1797836898;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i8HMglPRQwQTo10ynLnlipFCHHpOEPg3I16JgtW9w3s=;
        b=yLEvhs44eHmCaQdWlJMD+J4468P/ZnJmKE9bUgzhszgwhkUxRNNVR8pQcdntwet/Qs
         lxxXT4bSzg/9YErbo/ZHTg/Q3xz3dojDtQg3kwtIOIM7/Q7qmX9ESZ4JFYM9pbD81fbp
         iowSCVrYYWfY31Q5TZdoW/2eoJryYdhsz0t8wwkyEZ4JUNYvaLaUCtntVM0R4C/1j2l/
         yMdtA6c10mEWVfZZoYOeBVaFq+m829uRGhUy5TBPgY0zZk4caGYfnKwjDP1aRqS9sqXI
         1I9Lpi5prSqsSRiWVqWJYsTbPxN0gpGVWX7D5ain4DQbZ1iDi2BEIhKjBPLfz8qjvzvK
         5nOA==
X-Forwarded-Encrypted: i=1; AL+hErEDHLpehVqEFoyEXPymTVqVMXiZ1tsdCpx8gEwWYTYP/gbj16HqeeIWdqmjtapnXeBA8p6Tdw3qGb07qpDxbw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFv//fzHZVKqCQbTBcdULNTxnwT6Jgkf5Q6scccEeNoJ+mIcg6G
	G19yVZrZMEKOSSVxQmujVBoNQmBhmAPtfs080tW7yG+9AMr1B3FyMpQv
X-Gm-Gg: AZFdTZcONmA6csJFAkQbsomTwja5lGXrePyY80JRLxaqN1QwFIzDFAX58fRiL6JKonF
	N4iR/akKALRKiFxPB1f3LR099Xb+zf6JeK3upMjeUEptJctx9h2NeU80uR3J7eqnXFIEzIaIfTW
	Z0AoxcC9OSomvJ/LhE4Kotpk6ZeYbtma6uH1D012ECArT+mBjxTSz1F+B2EL59YCUXfNrgiKfHN
	KZyoEk9EcJScwI4v7nnj8rEsq05l/ApGAsopIGy9NUqPc8N5npGPFZSd7MIAPelzLo8tkp08xRC
	HsZ0u8qXTZ875UfuM1PiDui5PSM+J/iwFMje5OfO4oWbf8zHA28vlsNTS0cFjGrKVvqUbAhUcuc
	A9bpZn0yPHq+n7KKSXU93FSaNSgsHwDi6EincbQVk1KvBSxW++YPX4B+8Ms6u50PLcSlNK8Zmsu
	SFk13uhDX//d+g1IRfTmSd4QKuXYiWe3A2BsS/r1ijbVwZvDBft2sljoBw9XVAUM8LmYaGMt1+T
	lfiHalIB5IJ5aYBtc/dpFvdUc0LLes2Nl9io9VMWUbie91KQlEvzLb1t2HrH+vMEMBLEQYu9WaG
	sZT9WhPnzlmLPHkcSi5lkRjlYw==
X-Received: by 2002:a17:903:289:b0:2ed:1ef3:9ec with SMTP id d9443c01a7336-2f4a929a2efmr45226405ad.14.1797232097234;
        Sun, 13 Dec 2026 23:08:17 -0800 (PST)
Received: from dbg-srv ([188.253.12.39])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bba958sm33761985ad.76.2026.12.13.23.08.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:08:16 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Mike Christie <michael.christie@oracle.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Nicholas Bellinger <nab@linux-iscsi.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost-scsi: require NUL-terminated vhost_wwpn in endpoint ioctls
Date: Mon, 14 Dec 2026 07:07:32 +0000
Message-ID: <20261214070733.14714-1-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The endpoint ioctls pass vhost_wwpn to strcmp() and string formatting
without checking for a NUL terminator. A name can extend into the
following vhost_tpgt field and match a configfs target name longer than
the vhost_wwpn array. SET_ENDPOINT then saves an unterminated name.

On release, that saved name can fail to match the target, causing
vhost_scsi_clear_endpoint() to return before clearing the TPG's
vhost_scsi pointer. The device is still freed, leaving a dangling
pointer that LUN link and unlink callbacks can dereference.

SET_ENDPOINT accepted a non-NUL 224-byte WWPN. Closing the fd and
linking a LUN then reported:

  BUG: KASAN: slab-use-after-free in vhost_scsi_do_plug+0x44/0xf0
    vhost_scsi_port_link
    target_fabric_port_link
    configfs_symlink

During release, t.vhost_tpgt was 0, so cleanup's strcmp() failed to
match the target name.  The object was allocated by vhost_scsi_open()
and freed by vhost_scsi_release().

Reject SET_ENDPOINT and CLEAR_ENDPOINT requests without a NUL byte in
vhost_wwpn. This also ensures the saved name and the copy used during
release are terminated.

Fixes: 057cbf49a1f0 ("tcm_vhost: Initial merge for vhost level target fabric driver")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/vhost/scsi.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7a7..cfba2dc749d7 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -2477,6 +2477,9 @@ vhost_scsi_ioctl(struct file *f,
 			return -EFAULT;
 		if (backend.reserved != 0)
 			return -EOPNOTSUPP;
+		if (!memchr(backend.vhost_wwpn, '\0',
+			    sizeof(backend.vhost_wwpn)))
+			return -EINVAL;
 
 		return vhost_scsi_set_endpoint(vs, &backend);
 	case VHOST_SCSI_CLEAR_ENDPOINT:
@@ -2484,6 +2487,9 @@ vhost_scsi_ioctl(struct file *f,
 			return -EFAULT;
 		if (backend.reserved != 0)
 			return -EOPNOTSUPP;
+		if (!memchr(backend.vhost_wwpn, '\0',
+			    sizeof(backend.vhost_wwpn)))
+			return -EINVAL;
 
 		return vhost_scsi_clear_endpoint(vs, &backend);
 	case VHOST_SCSI_GET_ABI_VERSION:
-- 
2.34.1
