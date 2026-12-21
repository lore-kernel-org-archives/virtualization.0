Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822493;
	b=1ugYO1qTHIEeejhOYz+E3/6ciYNxLmByBVRMvYDi4rWCcD6Fa4CAOkSC5oPGQwZzSSO2
	 iVIMzUqUwWq7cP4ixXHdyIBoKWKHO2Q6HE9+cePBdhQv5EmFAPgLlkHYAgFYGGkxMVR/G
	 YsC72AfrDhkHmTsdx/QXV78ANVCXxXkLyLPif00fOuYnaYp1vVCUiKzz7ie3Ri3310coe
	 WnKCYk37oDFZIGqTM4rk+Miryjneequ4RRyvpbE1ayH1bR/0nfzPls8uzcHPziEs1yydx
	 9umYQueduSw9cnKNgULlTSwG5kwsHRvgYbp78NT7uPPe3+aIkLIfbt/yfXG6D38HDDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BCZmVutcvGQVfSDwJumwyClre4wTaQ8CnNio1HDbxsQ=;
	b=Ytpr3U7YL5Sw0/plQ3z+EvWBdmyAVTHPTbh9ct1WC7SuGiN0qTc0/ZbHD7kp5YgHq6B0
	 wsZW7D6Nx5oBffVBfyhEA1UNXsBZgQcIiDdxlT9Lt4k96rP5Df93LodVe1ngViJWszlgj
	 0HmSRCLKdlZ20aC4OM+M1K/SwHBEYh4uCAuAaLZBvb3D78jygzha+Fk8sw4SOcazTlOO5
	 5EFFfVAW0NxD6eo5x7SeC49xP6EWBbtpITwQBIp6XKKgeK3FitwDCL14vt8MGHQMSupsg
	 8BMVPKp7isBNeQXb0iVg9WtFBu1LzpA79mwjSjCPgwXAvVBHu28TB3IfQ4OByyGc+uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwJ++Qil;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11BB606A333
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 03:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D11BB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwJ++Qil
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b8f73b7093so6578957b3.1
        for <virtualization@lists.linux.dev>; Sun, 20 Dec 2026 19:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822492; x=1798427292; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BCZmVutcvGQVfSDwJumwyClre4wTaQ8CnNio1HDbxsQ=;
        b=xwJ++QilEOMN3WaQ6Ci3Gp+2Mvt8ljLgUe3dxLVxkeNicCYeiZnWJAOb1iEt+Z7w/J
         iuolfQIR1fSLun3pG2PUhYrI74kXeSPEKQ3wginIA68b5UBQR+SbTF7ZWuPrmH7Mm4sd
         DlBheG0J+i9me5e/oJp6DSchW5928VT+qpf3el37B3vTxbp5GCSh/YO5MKQH/ZydP6W1
         62yPhLioSTgY0To3ZgCivD5bLtc0/tW0YMbfm2H44Xs3tJ2f+RyfYnAMxI9akK810Sc7
         9kfp0Eb32xMc0FReaLj1YJ9gUyC+U5I7NI0mHtLZ5qawdex12XDH+EtcNflhxGWtKTTi
         Gjrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822492; x=1798427292;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BCZmVutcvGQVfSDwJumwyClre4wTaQ8CnNio1HDbxsQ=;
        b=ERGBUOtkvx/FNNiVWmbl4L9WTmRy3WUNQ8XLOraJ1XS4NU1yXURRmJQ3CtVuHSXlLv
         mFoDV+mAMih40EIXQ0jKRAfB+TURblQtCHL+VaiRe/u/Q+PvkH3i1zuKMYhLpSuj0UQv
         lYYpahz3yC9RMiH15xSOQZBLbe8QXJvJtycevrziP9V1Hwsj5FyZD/3Ji+zF5y39CRpk
         um/DTqjGrqQ/usRvybXOg7stRG603nNnDAJDgwTpKA9LZEQwjBgtB1xQrwW7lhT0k5n5
         B9Ctn5SZpO/ibS5HoeRUN1is/sYDZMoPjiX2kUbQ5cfBHU4Q9L3f38XAAdttXn1HVEyP
         mlQQ==
X-Forwarded-Encrypted: i=1; AL+hErFl6eIBBgAezgcLD/9q1tvi91CI8VAgHKEIN1uoZHB/nVu5dc9cU+0oztZVp9qhJpnFWGBUPuTnfBRoJAM6rw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFzk7ymB2KXiPCSUrJz2wCPMqQ5B1+QiNnUjSg/AR/Vk1kSG1Hj
	m+pWovER5xA11x6mIYabqF6U8EA9GbI05HdZwACWxAYXFEviboaO6BeB
X-Gm-Gg: AZFdTZdzzU/3CySPV7qN85lt1Xp9D8GVgUZ1U2VJHn3xJCRAq14NEhl7Td1DECb2sRj
	Zv2sxemrZyFgZmW9HaOg22B7evrvp9GznMOYN2JXMsDmstTwaU6dAT5eQlhAt0SdBjx4GzNJpT4
	JnzwaIIONdhDustN1FTDJArCh99skGbogjCuFBpDDwo6k55cLh1RwOK/p0bkNZC7EXgiBFhMWF+
	+n+Kzuom53srxVVfltqD13oVx08N+sXoSgQgKtIvzbGnlMfoWjM0WhlrsIp5leHjJn6iq5TZ33x
	sZIUZkdml7DBlj7PBkF/vbk3w77LFRZL99bSbRpcbxnLqAzohOsfxNwjvpbWCMmpVC6Lopfijn9
	ZBdMpP0KL7HT9PyN6ppayI1qIU2uNhk5BLBPsX+EIAZCoMfkUe/WShSBqzqp9V8ECLp/06LmNP8
	Ze7Ff1wb3WjPvloi37SVg50hKF1LGIzjUAhxzZVrhsRGd8lsuUbg1vzS1IrNbzcQwdcbGXG8HbE
	m7i/eHnVismPhTduTC/iLllPN5E3nzzXv/AwIYjPYtjf2XXbMnh3GdHsM19rt/zOs0TidNzU6hk
	N+O1j4i2GODcZW4wLe+tz28A1qWlEeJredWR7AYKGxMnYxbgjfvLvWbG2ktt8K4eZabaZqqNOfE
	Bn8RMRg==
X-Received: by 2002:a05:690c:f92:b0:8b9:4ad:634f with SMTP id 00721157ae682-8b904ad6aabmr3016987b3.105.1797822491786;
        Sun, 20 Dec 2026 19:08:11 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8ffb5841bsm8437147b3.17.2026.12.20.19.08.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:10 -0800 (PST)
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
Subject: [PATCH 0/2] virtio: Do not trust the admin command result length
Date: Mon, 21 Dec 2026 03:08:07 +0000
Message-ID: <20261221030809.2623255-1-jameswidner2@gmail.com>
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

vp_modern_avq_done() turns the used length reported by the device into
the result length of an admin command without comparing it with the
submitted buffers. The virtio VFIO migration driver then returns that
many bytes of its buffer to userspace as saved device state. A device
that reports more than it wrote, here the PF of the VF being migrated,
makes the driver return bytes the device never wrote: old page
contents on the first use of a buffer, or the previous device state
when a buffer is reused during PRE_COPY.

Patch 1 fails a command whose used length exceeds the status plus the
submitted result buffers. Patch 2 clears the migration buffer before
every DEV_PARTS_GET and rejects a result longer than the size the
driver asked for. Patch 2 is enough on its own for the code in the tree
today and is the only one with Cc: stable; patch 1 is hardening for
later users of the length. There is no build dependency between them;
the series is based on vfio next and applies unchanged to mainline
f9a8dc781b30.

A general used-length check in virtio_ring, commit 939779f5152d
("virtio_ring: validate used buffer length"), was reverted in commit
f124034faa91 ("Revert "virtio_ring: validate used buffer length"")
because legacy and other broken devices report wrong lengths. The
check here is only on the admin queue of a modern device, in the code
that goes on to use the length.

Both problems were pointed out in public on 2 September 2026 by the
Sashiko automated review bot (links in the patches).

Testing performed, QEMU guests of the base with a test device model;
unpatched / patch 1 alone / both patches:

  - 8193 bytes reported for 8192 submitted: accepted / EIO / EIO;
  - 6000 bytes for a 5000-byte state: accepted / accepted / EIO;
  - first use, old pages placed by a test helper: returned / returned /
    not returned;
  - reuse in PRE_COPY, previous result: returned / returned / not;
  - 16 bytes written and reported: accepted on all three; no hardware.

These findings were researched and validated with substantial
assistance from LLM-based tools, including Codex Daybreak, DeepSeek 4.1
Heretic, Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the
series and take responsibility for it.

James Widner (2):
  virtio-pci: Reject admin results longer than the submitted buffers
  vfio/virtio: Clear the device state buffer before each DEV_PARTS_GET

 drivers/vfio/pci/virtio/migrate.c  | 16 ++++++++++++++++
 drivers/virtio/virtio_pci_modern.c | 22 ++++++++++++++++++++--
 include/linux/virtio.h             |  1 +
 3 files changed, 37 insertions(+), 2 deletions(-)


base-commit: f920bde87fe6c62b993e72e9a1eeb4cff7cf4268
-- 
2.43.0

