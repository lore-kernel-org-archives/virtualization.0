Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280729;
	b=Y69p1uqrEUJZWMVI18+IXsw7h4vF2PweKGqFspJpL8wJBlWgeRMJhycGi6d23VXjY9ZI
	 OBNcRTxfz0aDSgTyuiqWeS+r309d6z1JZGNuY8en+NfDNc26dfs79RFolxaiXfT74IbvO
	 oYVLAGn/WILHoWfoEeY3f8TGukK4bS12/vARz5BlqM9NRTiLL7uAH2qP6vY+5zJPUXSOY
	 XbxOKLmwFMBgh+27OmwruxV80DeDkBdXKD54pGUjsQTi+MJ6cQVk6FUBHJhA0s9F5Yu01
	 7sPtTob32ufhLV+7plCqliPhNplnoTObClaVXy8LxVAVqiBoD0nQW328nUgX831ti9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uKKzoioia91b75MzRukFDLUAeXHIx3FeGbJ2vzoL4vw=;
	b=TkKEWNXdQgxjcXMDaR+JlwkyfKq5E6z0U1oIfSoygAE/hJ+GkfgYhEYlsDVbrQa5hXMn
	 uJgm20HCHMRv49AsaC0G4jg1VKMEco+/rVnfzJqbQpBuKDrcw1dqr+awKK6njnoeXCVuc
	 kFDLsoEha8Ug816QB5eUkud0wmzesNuFtLJhqz+FbRiqE1qnVCsYPY3OofTWV5V83nbtm
	 Jdl+aTSPK/0nXpPSwiD65fZ8Y8UtTx+oKemebgsHfkBRCJ3AOLz50f2ilZHlG/RooQTLj
	 rr2oUdO7wds8E0ycnx26H97TWXUe8swt2Q2i2wOEDvorFNlSR2OnmKiUguMSXo4eEWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUAGmw2u;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD90606A31F
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 20:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAD90606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUAGmw2u
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so481845e9.3
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 12:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797280727; x=1797885527; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uKKzoioia91b75MzRukFDLUAeXHIx3FeGbJ2vzoL4vw=;
        b=QUAGmw2uPp2waXmHfqGiJP+zNtmhY/AOSM388pDlHTQnUHxyMS9aQG8XUGatmwRYLJ
         4SW/kZW4JKVH9ml0GMaf8GjsvdMH6bPPT5vxje6Kiw2gduPx8fbFa2HlQMCLmKMq/L3H
         /M05nLv86IGypCPc+eFjWIje/d9ugFUlwXqQnBPBEvt5ay3Ugr0AfvFZBaDcOThPL+Zh
         Ts6Y3OOC9sDh0Z1+eqxgSZJiorzBencZvEFm2ksgFOgsgIGZBq/nXaXHs1/JIHYuX9sF
         cbPKEID5SG5DEJYAGm+kprctLTC3QFNQMtmZD9XvNPKNwbZ8Pi5CjIk1g4UThYV/u9rz
         kU1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280727; x=1797885527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uKKzoioia91b75MzRukFDLUAeXHIx3FeGbJ2vzoL4vw=;
        b=VEYEDb4CNp35nb988pXJP0mP9XeZtB+nnKjXFkyDVJlTrn20YXoxPYUfKwTgXmT4vx
         KnfsGjWz0bT3G5gD0YE4ydb1Ymxnv3gmHkN8QAE+eoOs2Q4Hd8ksC1IM3c7v8RlyXA8n
         EAzXZLJFrdzcEPQL/BHboizzw178ZLAwb/Mbf4ozq/b0h9bN5jK0QLXM0YtW8nrZemDe
         rINFdrHuZFdT77e6LOaNCiPr+E+K6neNgozpJ0YELyPr7qJXd5gNuxVvrGh2OA36FDh4
         vPAQviycTOLem/wdiXodXPTWARFAOxKm3bAjYtz51pGNG3lu4T0xMrNPuvw8XF0EvNUz
         qhtQ==
X-Forwarded-Encrypted: i=1; AL+hErF4CIPgZeN7K+a73sOBKQNFz3bTuXoF3c81Gfz8OYM6ax779H+rlZIqr1Ga2EHgdOWYY6rtzNyAhuvtG8UaEg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+emV8pLgNHsnM47ROtqH5ZdNAbHHzNlJMfp1DpQHkYq1fJ/iIO
	6KDx6ra9sL8Hrz2RU5Jo5j6ymP8mjJdnKuG7/VdDMhZzdnPzvpJtJMTT
X-Gm-Gg: AZFdTZdRQ7sugfBIFtfn2pxZEnGRs+AE8wjDVaGlX4ALkKOPTkDFRuWV+yhroarqZlM
	Lr1z0OTahdpNzbCa4m+ohZdZb6tz0IjH47Y+kcLjI7JOH5K91wkLBH6nmFyrIpP5SvV6KQmqY8r
	0aEOJR6prEWYzb9XModlfMB5xAXcFRJ95jFEzQfELg1C8QLf4kc/kAazJlMB1MJ/bA2LLPm7FDv
	8eEqAJGU7lBan+U1h4AcV2Ybdf7YRB2As2abeD9eI01OZgH3OE5s3JdW3sMn3N+JKidHDEMYsed
	jSj6XYtstmkSrQl0y7+EEVV0nWUtDm/YfEEYBCkxSRtTk08/zKoIP2qe2vPsRbFUcJS/nFa+8S0
	mpowGF0SXmf13iFwLTYihl4ILsi1/ym8IJwNRHD96rJXRaGRQjDB63RZrn55iVqGSo24Gxr6g/S
	0yxkMnJpTA//fjlk/fJ0w9RP09/d4VpouH4qCBveYFx0YlG9avSBtC/EKR4RyPKfi6L048TLwiu
	HjTSrShzv+kuQN5R+WhxaFFyvTvgjfX/CNL0H5/qHwHtG/8lz2c3voAOTFCU/8tZdDnGIgOOZYE
	Ks8+MH5AqjRzl23qB/jbGayIrYc4AETNynE=
X-Received: by 2002:a05:600c:3b9c:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bc368b2c7cmr154040075e9.32.1797280727079;
        Mon, 14 Dec 2026 12:38:47 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:e717:f228:b901:d540])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm23552045e9.8.2026.12.14.12.38.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:38:46 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	JiaJia <physicalmtea@gmail.com>
Cc: Amit Shah <amit@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] virtio: console: fix use-after-free after failed restore
Date: Mon, 14 Dec 2026 21:38:39 +0100
Message-ID: <20261214203840.863456-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209094722-mutt-send-email-mst@kernel.org>
References: <20260416233753.134082-1-physicalmtea@gmail.com> <20261209094722-mutt-send-email-mst@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 09, 2026 at 09:47:55AM -0500, Michael S. Tsirkin wrote:=0D
> Seems way too intrusive. No simpler way to handle this?=0D
=0D
FWIW the same stale port->out_vq is reachable from a simpler trigger=0D
than a failed restore, with no fault injection: unbind virtio_console=0D
(or hot-unplug the device) while a port fd is held open, then splice()=0D
to that fd. virtcons_remove() -> remove_vqs() frees the vqs; the open=0D
fd keeps struct port alive through its kref, but port->out_vq is left=0D
dangling, and port_fops_splice_write() dereferences it in=0D
is_rproc_serial(port->out_vq->vdev).=0D
=0D
KASAN, v7.4-rc1, x86-64, CONFIG_REMOTEPROC=3Dy (without it=0D
is_rproc_serial() short-circuits before the deref). The reproducer=0D
opens a port, unbinds the driver with the fd held open, then splices=0D
to it:=0D
=0D
  BUG: KASAN: slab-use-after-free in port_fops_splice_write+0x431/0x480=0D
  Read of size 8 at addr ffff8880028c8220 by task repro/70=0D
=0D
  Call Trace:=0D
   port_fops_splice_write+0x431/0x480=0D
   do_splice+0x8b8/0x1e90=0D
   __x64_sys_splice+0x146/0x200=0D
   do_syscall_64+0xda/0x4b0=0D
=0D
  Allocated by task 1:=0D
   __vring_new_virtqueue_split ... setup_vq ... init_vqs=0D
   virtcons_probe=0D
=0D
  Freed by task 70:=0D
   kfree ... vp_del_vqs ... remove_vqs=0D
   virtcons_remove=0D
   virtio_dev_remove=0D
   device_release_driver_internal=0D
   unbind_store=0D
=0D
remove_vqs() is the common teardown for both your restore path=0D
(virtcons_freeze -> remove_vqs) and this unplug path (virtcons_remove=0D
-> remove_vqs), so nulling the vq pointers there, as you do, covers=0D
this case too.=0D
=0D
On "simpler": you have already made wait_port_writable() the gate, with=0D
=0D
	if (!port->guest_connected || !port->out_vq)=0D
		return -ENODEV;=0D
=0D
and both the write and splice paths call it. The only reason=0D
splice_write still needs its own=0D
=0D
	if (!port->portdev || !port->out_vq)=0D
		return -ENODEV;=0D
=0D
is that it dereferences port->out_vq in is_rproc_serial() at the top of=0D
the function, before it calls wait_port_writable(). Moving that=0D
is_rproc_serial() check down to after wait_port_writable() -- where the=0D
write path already sits -- makes the dedicated splice guard redundant,=0D
and it can go.=0D
=0D
That is just the one guard, though. splice_write is the only caller=0D
that touches a queue before calling wait_port_writable(); the read,=0D
control and hvc-console paths don't go through it.=0D
=0D
Conversely, one part of the nulling earns its keep beyond guarding=0D
reads: NULLing portdev->in_vqs/out_vqs also closes a latent=0D
double-free. On a failed restore init_vqs() frees those arrays in its=0D
error path, and a later unbind frees them again in remove_vqs();=0D
today neither path clears the pointer, so the second kfree() is a=0D
double-free.=0D
=0D
Having reviewed the whole patch in detail, my own view is that this=0D
breadth is necessary rather than excessive: it is one fix against a=0D
wide, staged teardown surface, not several changes bundled, so I would=0D
not hold it up as too intrusive. Also, any attempt to simplify, like by=0D
using a single flag, simply ended up being more complicated.=0D
=0D
I can post the full reproducer (a ~40-line program + initramfs) and=0D
test whatever shape you settle on.=0D
=0D
Thanks,=0D
Stjepan=0D
