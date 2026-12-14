Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231896;
	b=rATCUPakUK9+Jvrub1rFvL47ekvGvH2+IRv6ocCYYAaTri0z285VK4xWKSbLgCCwIXpM
	 YrUu0a77Y+w7eAYxZzFaVrMv9J+Jh1AKawZj9ffIkc615QEyiI7auP+vsvZj92zdO/c3B
	 6qdR69JTF2Dic7w6HflTjykpzhmfFzelHxe8TUHe48L8XcZBsCBrwriGVpmzM/61tTvuc
	 PkJmdRP5NfP9kM4rQP2w6l3a4e8xlGJs8kZ8jokRzGzyGWGpIhiRUz1M9DO9tEN5LiZc1
	 lfA1W8L8JeYxcBFTm7RfCm1UGlOa487dTxTbV6lBtuOTt5oSMvjlCA80SFZfE+LfGQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hT9sThw+AIJadd4+vuegSqoJ6jchB8itQ+nyZBvPxYk=;
	b=AkKqL3ebwGossTY+/TZ4SN5UPSJucZ8ouVR8/kSwxEuvsj/x2X9dKU3VgLao5Pi9Z6P1
	 5/9T0hKsxoayysv8xM5OhuMdSmpgzIMVU4Jpt9AeT9HbuTueZQdDUNwEVaDTlfNz+imAD
	 oBJCxmUxUWbZdmwKnRFOFBk+Y7fV9Xzqewd9xpOfQPjFz8lSTadW8uRo6B4YrU0qfgVqa
	 mLzTco3QAD/Yq1Kw2CC4Rd5vRNHD7VGQxagwPeYHi60qCXG51GJ4UF7lf/DT7vL8nXqnc
	 mo+XSb0nVRcSfB7f3uoMHR1Nj9qsvmHB3/jvPkzcEspJKPVkQaIyanLD1ZRVLXaX6rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HY7+rgWQ;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED59606A31D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 07:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HY7+rgWQ
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so1040729b3a.0
        for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 23:04:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231895; x=1797836695; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hT9sThw+AIJadd4+vuegSqoJ6jchB8itQ+nyZBvPxYk=;
        b=HY7+rgWQw4ouYAr40rELkrmYQrm+H/iJqPRqC7GLd4oMEhJET56l3YLSohzEgtEcrJ
         3fKB42d2IZcn5rD62VrAsuINnFbef81CrpZ7McGVjA1IVBaNJ5DkDgYVflo905lo80ro
         QRdVtT09OJ6vAGLtw1nOofsAiuafEo4BSDmK0+38DU4RFHij18jAMe+9E0aILXbcRpXE
         ulYhkHh684kq53CQQgefWR+zSgjD8eWMChFDr89SqagsuPDA1J989BAZaCnrVfOAt6A9
         SB74AaC/Hm/+8ETJJ/ljUaG/F5bGrMFKksZwlQQBbHsyNqdDAiTiD6p6QfnW6runMZa8
         KTJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231895; x=1797836695;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hT9sThw+AIJadd4+vuegSqoJ6jchB8itQ+nyZBvPxYk=;
        b=vlyr7N38zvA1wWwTPWdMXvSMxYAgwuVotzTrXAuR3Ljm6YdKCMPogQFqwOzZN9OviB
         XhFui2tDItmyKWh5wPnizHhqu8RvZQhcqDaNDdKD8j+LUx6vaSYdN6HrJ7r4BuAzfvSM
         IAvirHjE6JxUD3qhdNWSp5iq4mntfRMTrhARUotz7iczuZmjDGEMsUG2sneHOjUX10LZ
         GkjQkg1MOKnA7R33PoV0FlKH7TDOfUqdV4C1Le9eoDTaz39SucgfvLSJwe0L7tWat9Ko
         SXKV1KI/xW4R84ZspML80nuHdpEMuoTQfZj0KGKFMurgcqvfpJVZwrnQLMbOaicXRCeG
         7KGg==
X-Forwarded-Encrypted: i=1; AL+hErHAGlYQhKNY3SIW5Eq11Y5PaIzUjwFVxvnIxnC+R3K1u0jL/hv0FzFWCUh6GHlzPsPfWd0K1+Z3GwbwwkE9cg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGKORUVv0i61AF3tFE9wbaPrUfTOMGNsSxNRLF+Log1PMsore/g
	U4NbIDjEFH36QKYCYebgdWfIKH+oeRJvq2+BWlNL16wUrtJ9AUsZu65B
X-Gm-Gg: AZFdTZfXnvQ3bDwjK/P694y/hMxqEyuQ8Fal4zxN16GqTkulYdsGYKhCpv0pqVyVtlo
	CYuG8i/TBPKQ6NgUkb1XIr8pHOzP7NL8V6IQVtheiD8jIixtgp9+DrFXMjU0jPjTjQ2JpRIPNKi
	pGsOngk0SBZ5h+6Z1sA01stcKK26vCi9gCTlLo7BbwIeEQQLlg+F8Zp5e77k/ne6r/kCbx1CGmu
	8fgqPp0X+caU7N5HSj+DvvsQ8WWwT8A54tNiB3/nwb/ZLPj/hDQfPUNvvUFjvI5pYEkGIdpp6x+
	heTOxyiWUOSBMMHMRkcjcj+/5trlxPOWHtcOGClvr93sNICWmEJYOiltDxl9TtgN8oT7aYuta4l
	rFK/Gk89aW6t1bI/x8Q8mvZAVh66ZwBtuN8wI4KYX0sJyUBvKkjCzOqrEDmCR2UBIIOc0Q8gNdf
	3uxB4y5SGEYxvsphngnsCQz5WN122rlefPHLMgApjX0GrrgbheMx+giVy7JhKYqP94PPkaWcVEy
	bP7Ya8KX5y9w1fnZBJ1g1vLRMjWqKxaT+XJjjNLL4HqDl0iR+7WMY99RzrrUSUO3YKBCInztCyk
	tGimiEbJHgUPPti9nV5MC+Om2KW7Mp9Yvd1OPufOSTmFGms=
X-Received: by 2002:a05:6a00:b47:b0:8e1:8f12:314d with SMTP id d2e1a72fcca58-8e984bdcbdamr3985028b3a.20.1797231894173;
        Sun, 13 Dec 2026 23:04:54 -0800 (PST)
Received: from dbg-srv ([188.253.12.39])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44d93828sm2708449b3a.31.2026.12.13.23.04.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:04:53 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Mike Christie <michael.christie@oracle.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Asias He <asias@redhat.com>,
	Nicholas Bellinger <nab@linux-iscsi.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost-scsi: reject duplicate tpgt entries
Date: Mon, 14 Dec 2026 07:04:10 +0000
Message-ID: <20261214070410.14505-1-physicalmtea@gmail.com>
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

Different configfs TPG names, such as tpgt_1 and tpgt_01, can resolve
to the same target ID. When both match an endpoint,
vhost_scsi_set_endpoint() overwrites the first TPG in vs_tpg[]. Cleanup
then misses that TPG, leaking its configfs dependency and leaving its
vhost_scsi pointer dangling after the device is released. A later LUN
link or unlink can access the freed device.

Creating tpgt_1 and tpgt_01, setting the endpoint, closing the vhost fd,
and linking a LUN to tpgt_1 reports:

  BUG: KASAN: slab-use-after-free in vhost_scsi_do_plug+0x44/0xf0
    vhost_scsi_port_link
    target_fabric_port_link
    configfs_symlink

The object was allocated by vhost_scsi_open() and freed by
vhost_scsi_release().

Reject an occupied slot before taking the new TPG's configfs dependency,
and use the existing rollback path to undo earlier bindings.

Fixes: 4f7f46d32c98 ("tcm_vhost: Use vq->private_data to indicate if the endpoint is setup")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/vhost/scsi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7a7..d2548a7f2f7a 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -2121,6 +2121,14 @@ vhost_scsi_set_endpoint(struct vhost_scs
 		tv_tport = tpg->tport;
 
 		if (!strcmp(tv_tport->tport_name, t->vhost_wwpn)) {
+			if (vs_tpg[tpg->tport_tpgt]) {
+				pr_warn("Duplicate vhost-scsi tpgt %u for %s\n",
+					tpg->tport_tpgt, tv_tport->tport_name);
+				mutex_unlock(&tpg->tv_tpg_mutex);
+				mutex_unlock(&vhost_scsi_mutex);
+				ret = -EEXIST;
+				goto undepend;
+			}
 			/*
 			 * In order to ensure individual vhost-scsi configfs
 			 * groups cannot be removed while in use by vhost ioctl,
-- 
2.34.1
