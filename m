Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437034;
	b=0+nmOKHVTi5pBEj7t+EgVixj7FWPYx9dtIC1gXckuYkHyRx2WkV1yPk3/ypfopGWfTnG
	 XL5YoqO3oYBM2tvmNyKBS4kiyr9N5iEGNqrvr2cPhAD8S5D9R977L/IJQKjc+9d/Neqh1
	 P/fJG4bO5j1n6vMJZGWDIdspsq7/yfHy/MwCBf12hjxAYSjhp18QkgjN/+JFrEE3NG3Sh
	 Q1Hi0JB9JGoE9PWaC/WUErehQUNEHAi6mjhzISsbEp/Dy0NYHK9WrGfRVvbShUydf+ICx
	 6AC+0TbCY3cMj5ZlGI51JEBz53XLb6PWu4Wn5giSmiLShUyHQW+no29lkpZTSWBlwOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437034;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=FwvuyONKXwwA4AnmYIVXUqnIK02RPoHMsYRESQ36XbM=;
	b=Tfo8c9y+KXwSlzxKphPR9ggoGSRpAOHcnM62o8RJXbsbB0MhWu9vCS5lELY3vEK+yLza
	 TFPdh+2/wFWuJJ2gGfIn+HMZ8xZ2RrU/0ky0NZWmuj0hm0ivGgr2BtFeGIcjUjuMDzHQC
	 s/QECkL5ANzMM5fquSZmwfspOtMdhRBFmLO10rsmjMFDhQt7UZtH+JkPyz4n6RxYjHDA8
	 1Q2PlsX3j+L5Xhk5aN9Yd5GKwwgsX+6ci+N1XjBQRUNpbpNmyiUqpLU742nfH9UHKH1ck
	 kRznR75RuCsfK9kwyhl9Vw4HsCmy0hv263C21UEkuC6S4WbTvvE+MzFMBiFUl92f0pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JxXWcqQT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=P1J7VMLx;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JxXWcqQT;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=P1J7VMLx;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE3A606A320
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 16:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECE3A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JxXWcqQT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=P1J7VMLx;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JxXWcqQT;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=P1J7VMLx
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 4CF771F797;
	Wed, 16 Dec 2026 16:03:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797437018; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=FwvuyONKXwwA4AnmYIVXUqnIK02RPoHMsYRESQ36XbM=;
	b=JxXWcqQTPkwm2qKGjT16Ef5lPhcHJh3+iCwJ+zn/t1Ze2v8W4vFZxgBwO9GF+XDJVkiu8S
	EFsqd5npd44LgDTqINog4Ob+edzbl8oxDlzhUSfm8JU15KmE0f4GXdM7hqPfmD94vDkSBu
	QejZRGbIAid2S0yibLjmzm6XXT/+Aug=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797437018;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=FwvuyONKXwwA4AnmYIVXUqnIK02RPoHMsYRESQ36XbM=;
	b=P1J7VMLxSULNLZ+1TIi68QLMISTJvZFgVZcSD1rkzxkFR5PCBEIcU3NdGXdiuPbzRHTEDT
	n8p8ahMDnfhLruBQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=JxXWcqQT;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=P1J7VMLx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797437018; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=FwvuyONKXwwA4AnmYIVXUqnIK02RPoHMsYRESQ36XbM=;
	b=JxXWcqQTPkwm2qKGjT16Ef5lPhcHJh3+iCwJ+zn/t1Ze2v8W4vFZxgBwO9GF+XDJVkiu8S
	EFsqd5npd44LgDTqINog4Ob+edzbl8oxDlzhUSfm8JU15KmE0f4GXdM7hqPfmD94vDkSBu
	QejZRGbIAid2S0yibLjmzm6XXT/+Aug=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797437018;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=FwvuyONKXwwA4AnmYIVXUqnIK02RPoHMsYRESQ36XbM=;
	b=P1J7VMLxSULNLZ+1TIi68QLMISTJvZFgVZcSD1rkzxkFR5PCBEIcU3NdGXdiuPbzRHTEDT
	n8p8ahMDnfhLruBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CB7C813408;
	Wed, 16 Dec 2026 16:03:37 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id RZC8LVm2ImutBgAAD6G6ig
	(envelope-from <tzimmermann@suse.de>); Wed, 16 Dec 2026 16:03:37 +0000
From: Thomas Zimmermann <tzimmermann@suse.de>
To: airlied@redhat.com,
	jfalempe@redhat.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	airlied@gmail.com,
	simona@ffwll.ch,
	shiyongbang@huawei.com,
	tiantao6@hisilicon.com,
	kong.kongxinwei@hisilicon.com,
	kraxel@redhat.com,
	javierm@redhat.com,
	ville.syrjala@linux.intel.com
Cc: dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH 0/8] drm/damage: Add framebuffer damage iterators
Date: Wed, 16 Dec 2026 16:53:41 +0100
Message-ID: <20261216160334.63561-1-tzimmermann@suse.de>
X-Mailer: git-send-email 2.56.1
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
X-Rspamd-Queue-Id: 4CF771F797
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_TO(0.00)[redhat.com,linux.intel.com,kernel.org,gmail.com,ffwll.ch,huawei.com,hisilicon.com];
	RCPT_COUNT_TWELVE(0.00)[15];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Level: 
X-Spam-Score: -12.01

User space supplies damage information in framebuffer coordinates, but
the current damage iterator processes them in plane coordinates. Add a
framebuffer damage iterator that returns the framebuffer coordinates.

A number of drivers update their hardware's video memory based on the
damage information. The hardware then handles the plane geometry. If
the damage iterator clipped against the plane, invisible parts of the
framebuffer are not updated. We currently fix this up by brute-force
copying, which prevents fast panning in hardware.

Convert most of the affected drivers to the new framebuffer damage
iterator. They now update their video memory from the given framebuffer
plus the full damage information. No more brute-force copying for
panning.

The series has been tested on each drivers' rsp. hardware. A number
of frambuffer-damage tests have been added to the existing unit tests
for damage helpers. All tests passed.

Thomas Zimmermann (8):
  drm/damage: Reorder drm_damage_helper.{c,h} source code
  drm/damage: Merge damage rectangles with drm_rect_enclose()
  drm/damage: Add framebuffer damage iterator
  drm/ast: Use framebuffer damage iterator
  drm/bochs: Use framebuffer damage iterator
  drm/cirrus-qemu: Use framebuffer damage iterator
  drm/hisilicon/hibmc: Use framebuffer damage iterator
  drm/mgag200: Use framebuffer damage iterator

 drivers/gpu/drm/ast/ast_cursor.c              |   3 +-
 drivers/gpu/drm/ast/ast_mode.c                |   6 +-
 drivers/gpu/drm/drm_damage_helper.c           | 204 +++++++++++-----
 drivers/gpu/drm/drm_rect.c                    |  17 ++
 .../gpu/drm/hisilicon/hibmc/hibmc_drm_de.c    |   7 +-
 drivers/gpu/drm/mgag200/mgag200_mode.c        |   7 +-
 .../gpu/drm/tests/drm_damage_helper_test.c    | 219 ++++++++++++++++++
 drivers/gpu/drm/tiny/bochs.c                  |   7 +-
 drivers/gpu/drm/tiny/cirrus-qemu.c            |   6 +-
 include/drm/drm_damage_helper.h               |  65 ++++--
 include/drm/drm_rect.h                        |   1 +
 11 files changed, 449 insertions(+), 93 deletions(-)

-- 
2.56.1

